package p;
  typedef logic [3:0][1:0] t;
  parameter t P = 'h1b;
  function automatic logic [3:0] f(logic [3:0] d, t s);
    for (int k = 0; k < 4; k++) f[k] = d[s[k]];
  endfunction
endpackage
module dut (input logic [3:0] a, output logic [3:0] o);
  import p::*;
  assign o = f(a, P);
endmodule
