package p;
  typedef logic [3:0][1:0] t;
  parameter t P = '{2'd3, 2'd2, 2'd1, 2'd0};
  function automatic logic [3:0] f(logic [3:0] d, t s);
    for (int k = 0; k < 4; k++) f[k] = d[s[k]];
  endfunction
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] o);
  assign o = f(a, P);
endmodule
