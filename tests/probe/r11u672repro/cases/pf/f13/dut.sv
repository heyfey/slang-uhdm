package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    int n;
    n = $bits(a);
    f = a;
  endfunction
endpackage
