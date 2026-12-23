// pass 784 verifier grid QV: x16 with the based-literal range packed (`input logic [4'd6:4'd2] d`) and `$high`
module dut (input logic [4'd6:4'd2] d, output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
