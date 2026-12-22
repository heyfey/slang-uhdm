// pass 784 verifier grid QV: n01 with an unsized based-literal size (`['h5]`) and `$high`
module dut (input logic [3:0] d ['h5], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
