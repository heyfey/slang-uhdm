// pass 784 verifier grid QV: x16 with `$low` (the right bound `4'd2`)
module dut (input logic [3:0] d [4'd6:4'd2], output logic [7:0] o);
  wire [7:0] w = $low(d);
  assign o = w;
endmodule
