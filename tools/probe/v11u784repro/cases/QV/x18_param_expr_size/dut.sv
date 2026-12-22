// pass 784 verifier grid QV: n01 with an arithmetic size over a parameter (`[W+1]`) and `$high`
module dut #(parameter int W = 4) (input logic [3:0] d [W+1], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
