// pass 784 verifier grid QV: n01 with a variable's declaration initializer in place of the net's (`logic [7:0] w = $high(d);`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  logic [7:0] w = $high(d);
  assign o = w;
endmodule
