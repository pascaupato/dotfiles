; Copy of snacks.nvim's queries/latex/images.scm without `inline_formula`:
; inline math ($...$) stays as text, only block math and images are rendered.
(displayed_equation
  (#set! image.ext "math.tex"))
  @image.content @image

((math_environment
  (#set! image.ext "math.tex"))
  @image.content @image
  (#not-has-ancestor? @image "displayed_equation" "math_environment"))

(graphics_include
  (_ (path) @image.src)
) @image
