(comment) @annotation

(element
  (start_tag
    (tag_name) @name)) @item

(self_closing_tag
  (tag_name) @name) @item

; Control flow blocks: shown as `@if (condition)`, `@for (item of items)`, ...
(if_statement
  "@" @name
  (control_keyword) @name
  condition: (_) @context) @item

(else_if_statement
  "@" @name
  .
  (control_keyword) @name
  .
  (control_keyword) @name
  condition: (_) @context) @item

(else_statement
  "@" @name
  (control_keyword) @name) @item

(for_statement
  "@" @name
  (control_keyword) @name
  declaration: (_) @context) @item

(empty_statement
  "@" @name
  (control_keyword) @name) @item

(switch_statement
  "@" @name
  (control_keyword) @name
  value: (_) @context) @item

(case_statement
  "@" @name
  (control_keyword) @name
  value: (_) @context) @item

(default_statement
  "@" @name
  (control_keyword) @name) @item

(defer_statement
  "@" @name
  (control_keyword) @name) @item

(let_statement
  "@" @name
  (control_keyword) @name
  (assignment_expression
    name: (identifier) @name)) @item
