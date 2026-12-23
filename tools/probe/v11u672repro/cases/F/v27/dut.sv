package aa;
  parameter int K = 1;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
program top;
  import aa::*;
  logic [3:0] q;
  initial q = f(4'h1);
endprogram
