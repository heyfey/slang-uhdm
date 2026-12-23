// pass 784 verifier grid QV: n01 with a dimension argument naming the packed dimension (`$high(d, 2)`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d, 2);
  assign o = w;
endmodule
