for $autor in distinct-values(//libro/autor)
let $cantidad := count(//libro[autor = $autor])
where $cantidad > 1
return
  <resultado>
    {concat($autor, " - Total: ", $cantidad, " Libros")}
  </resultado>
