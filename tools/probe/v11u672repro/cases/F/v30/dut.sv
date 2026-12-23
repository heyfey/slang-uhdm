package aa;
  parameter int K = 1;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
program top(input logic [3:0] d, output logic [3:0] q);
  import aa::*;
  assign q = f(d);
endprogram
