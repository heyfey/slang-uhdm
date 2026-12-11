package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] a_vec;
    a_vec = a;
    f = a_vec;
  endfunction
endpackage
module ch(input logic [3:0] d, output logic [3:0] q);
  assign q = aa::f(d);
endmodule
module top(input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1, output logic [3:0] q2);
  import aa::*;
  ch u0(.d(d), .q(q0));
  ch u1(.d(~d), .q(q1));
  always_comb q2 = f(d);
endmodule
