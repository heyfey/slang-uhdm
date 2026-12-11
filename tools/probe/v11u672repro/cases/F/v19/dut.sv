package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
module ch(input logic [3:0] d, output logic [3:0] q);
  import aa::*;
  assign q = f(d);
endmodule
module top(input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1);
  ch u0(.d(d), .q(q0));
  ch u1(.d(d), .q(q1));
endmodule
