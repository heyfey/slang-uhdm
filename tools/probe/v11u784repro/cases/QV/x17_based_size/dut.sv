// pass 784 verifier grid QV: n01 with a based-literal size (`[4'd5]`) and `$high`
module dut (input logic [3:0] d [4'd5], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
