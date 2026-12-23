// pass 784 verifier grid QV: n01 with `$size(d)`
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $size(d);
  assign o = w;
endmodule
