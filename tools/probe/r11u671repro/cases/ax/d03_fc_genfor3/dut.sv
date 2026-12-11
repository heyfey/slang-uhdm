package p;
  typedef logic [3:0][1:0] t;
  parameter t P = {8'h1b};
  function automatic logic [3:0] f(logic [3:0] d, t s);
    for (int k = 0; k < 4; k++) f[k] = d[s[k]];
  endfunction
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(a, P);
  end
endmodule
