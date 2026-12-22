// pass 784 verifier grid QV: n01 with a range of based literals (`[4'd6:4'd2]`) and `$high`
module dut (input logic [3:0] d [4'd6:4'd2], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
