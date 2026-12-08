///|
pub suberror GeneratorError {
  GeneratorError(String)
}

///|
fn require(condition : Bool, message : String) -> Unit raise GeneratorError {
  if !condition {
    raise GeneratorError(message)
  }
}

///|
fn text(value : Json) -> String raise GeneratorError {
  match value {
    String(s) => s
    _ => raise GeneratorError("expected string")
  }
}

///|
fn get(value : Json, key : String) -> Json {
  match value {
    Object(m) => m.get(key).unwrap_or(Json::null())
    _ => Json::null()
  }
}

///|
fn has(value : Json, key : String) -> Bool {
  match value {
    Object(m) => m.contains(key)
    _ => false
  }
}

///|
fn str_default(
  value : Json,
  key : String,
  fallback : String,
) -> String raise GeneratorError {
  if has(value, key) {
    text(get(value, key))
  } else {
    fallback
  }
}

///|
pub fn request(value : Json) -> Json raise GeneratorError {
  match text(get(value, "op")) {
    "generate_medal" =>
      generate_medal(
        text(get(value, "bits")),
        mode=str_default(value, "mode", "normal"),
        orientation=str_default(value, "orientation", "canonical"),
        mirror=if has(value, "mirror") {
          match get(value, "mirror") {
            True => true
            False => false
            _ => raise GeneratorError("mirror must be a boolean")
          }
        } else {
          false
        },
      )
    _ => raise GeneratorError("unknown operation")
  }
}
