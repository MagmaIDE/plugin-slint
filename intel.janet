# Pure-Janet JetBrains-style language intelligence for slint.

(def- slint-keywords ["export" "component" "struct" "enum" "global" "inherits" "import" "from" "in" "out" "in-out" "private" "property" "callback" "pure" "function" "animate" "states" "transitions" "for" "if" "else" "root" "self" "parent" "true" "false"])
(def- slint-stdlib ["Window" "Rectangle" "Text" "Image" "HorizontalLayout" "VerticalLayout" "GridLayout" "TouchArea" "FocusScope" "ScrollView" "Button" "LineEdit"])
(def- slint-symbol-rules [["component " "class"] ["export component " "class"] ["struct " "struct"] ["export struct " "struct"] ["enum " "enum"] ["global " "module"] ["export global " "module"] ["function " "function"] ["pure function " "function"]])
(def- slint-import-prefixes ["import "])

(lang-intel/define "slint"
  {:keywords slint-keywords
    :completions (janet-intel/context-completions "slint" slint-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "slint" buf path text slint-symbol-rules slint-import-prefixes))
    :hover (janet-intel/hover-with-ast "slint")
    :inspections [(janet-intel/todo-inspection "slint")
                  (janet-intel/trailing-ws-inspection "slint")]
    :intentions [(janet-intel/flip-eq-intention "slint")
                 (janet-intel/doc-comment-intention "slint" "//")]})
