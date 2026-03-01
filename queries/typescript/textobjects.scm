
;; Outer function (includes assignment, name, params, body)
(
  lexical_declaration
    (variable_declarator
      name: (identifier)
      value: (arrow_function)
    )
) @function.outer

(
  function_declaration
) @function.outer

(
  method_definition
) @function.outer


;; Inner function (body only)
(
  arrow_function
    body: (statement_block)
) @function.inner

(
  function_declaration
    body: (statement_block)
) @function.inner

(
  method_definition
    body: (statement_block)
) @function.inner
