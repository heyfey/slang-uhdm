package p;
  typedef logic [3:0][1:0] t;
  parameter t P = {8'h1b};
  function automatic logic [3:0] f(logic [3:0] d, t s);
    for (int k = 0; k < 4; k++) f[k] = d[s[k]];
  endfunction
endpackage
module c3 import p::*; (input logic [3:0] a, output logic [3:0] o);
  assign o = f(a, P);
endmodule
module c2 (input logic [3:0] a, output logic [3:0] o);
  c3 u (.a(a), .o(o));
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  c2 u (.a(a), .o(o));
endmodule
