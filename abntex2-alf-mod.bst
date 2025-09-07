ENTRY
  { author
    title
    journal
    year
    volume
    number
    pages
  }
  { label author year }

FUNCTION {format.authors}
{ author empty$
    { "" }
    { author " " * uppercase } % Transforma os autores em MAIÚSCULAS na bibliografia
  if$
}

FUNCTION {format.title}
{ title empty$
    { "" }
    { title " " * }
  if$
}

FUNCTION {format.journal}
{ journal empty$
    { "" }
    { journal " " * }
  if$
}

FUNCTION {format.year}
{ year empty$
    { "" }
    { year " " * }
  if$
}

FUNCTION {output.bibitem}
{ "\bibitem{" label * "}" * newline$
  format.authors output
  format.title output
  format.journal output
  format.year output
  newline$
}

READ
EXECUTE {begin.bibitem}
ITERATE {output.bibitem}
EXECUTE {end.bibitem}
