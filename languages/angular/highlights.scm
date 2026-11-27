; Capture names follow the list Zed themes support:
; https://zed.dev/docs/extensions/languages#syntax-highlighting
; Zed gives precedence to later patterns, so generic rules come first.
; Dotted names fall back by prefix (e.g. `tag.component` -> `tag`).

; ---------- HTML ----------

(tag_name) @tag

(erroneous_end_tag_name) @tag

(doctype) @tag.doctype

(attribute_name) @attribute

(quoted_attribute_value) @string

(attribute_value) @string

(comment) @comment

(entity) @string.special

; `.html` suffix matches Zed's HTML extension, so themes can style tag delimiters.
"=" @punctuation.delimiter.html

[
  "<"
  ">"
  "<!"
  "</"
  "/>"
] @punctuation.bracket.html

; Custom elements (Angular components): styled as tags, themes may override.
((tag_name) @tag.component
  (#match? @tag.component "-"))

; ---------- Expressions ----------

(identifier) @variable

(string) @string

(template_chars) @string

(number) @number

(unit) @number

(regular_expression) @string.regex

((identifier) @boolean
  (#any-of? @boolean "true" "false"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "null" "undefined"))

((identifier) @variable.special
  (#any-of? @variable.special "this" "$event" "$implicit" "$index" "$first" "$last" "$even" "$odd" "$count"))

(pair
  key: (identifier) @property)

(member_expression
  property: (identifier) @property)

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#eq? @function.builtin "$any"))

(arrow_function
  parameters: (identifier) @variable.parameter)

(pipe_operator) @operator

(pipe_call
  name: (identifier) @function)

[
  (unary_operator)
  (coalescing_operator)
  (conditional_operator)
  (ternary_operator)
] @operator

(binary_expression
  operator: _ @operator)

(concatenation_expression
  "+" @operator)

[
  "=>"
  "..."
] @operator

[
  "."
  "?."
  "!."
  ","
  ";"
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "{{"
  "}}"
] @punctuation.special

(template_substitution
  [
    "${"
    "}"
  ] @punctuation.special)

; ---------- Bindings ----------

; [prop], (event), [(model)], [class.x], [style.width.px], [@trigger]
(binding_name
  (identifier) @attribute)

; [attr.x], [style.x]
(binding_name
  (member_expression
    object: (identifier) @attribute
    property: (identifier) @attribute))

; [style.width.px]
(binding_name
  (member_expression
    object: (member_expression
      object: (identifier) @attribute
      property: (identifier) @attribute)))

(style_unit) @attribute

(class_binding
  [
    (identifier)
    (class_name)
  ] @attribute)

(property_binding
  [
    "["
    "]"
  ] @punctuation.bracket)

(event_binding
  [
    "("
    ")"
  ] @punctuation.bracket)

(two_way_binding
  [
    "[("
    ")]"
  ] @punctuation.bracket)

(animation_binding
  [
    "[@"
    "]"
  ] @punctuation.bracket)

; Quotes around binding expressions keep the attribute-value color.
(property_binding
  [
    "\""
    "'"
  ] @string)

(event_binding
  [
    "\""
    "'"
  ] @string)

(two_way_binding
  [
    "\""
    "'"
  ] @string)

(animation_binding
  [
    "\""
    "'"
  ] @string)

(structural_directive
  [
    "\""
    "'"
  ] @string)

; *ngIf, *ngFor ...
(structural_directive
  "*" @punctuation.special
  (identifier) @attribute)

(structural_assignment
  operator: (identifier) @keyword)

; #ref template variables
((attribute_name) @variable.special
  (#match? @variable.special "^#"))

; ---------- Control flow ----------

"@" @keyword

[
  (control_keyword)
  (special_keyword)
  (prefetch_keyword)
] @keyword

(defer_trigger_condition
  trigger: (identifier) @keyword)

(icu_category) @keyword

[
  "plural"
  "select"
] @keyword
