package p;
  typedef logic [3:0][1:0] t;
  parameter t P = {8'h1b};
  function automatic logic [3:0] f(logic [3:0] d, t s);
    for (int k = 0; k < 4; k++) f[k] = d[s[k]];
  endfunction
endpackage
module sub import p::*; (input logic [3:0] a, output logic [3:0] o);
  assign o = f(a, P);
endmodule
module dut (input logic [3:0] a, output logic [3:0] o1, o2);
  sub u1 (.a(a), .o(o1));
  sub u2 (.a(a), .o(o2));
endmodule
