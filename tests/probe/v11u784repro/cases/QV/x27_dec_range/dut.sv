// § unpkQueryVecBoundShares784v verifier grid QV: x16 with decimal bounds (`[6:2]`) and `$high`: a fresh constant, folded
module dut (input logic [3:0] d [6:2], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
