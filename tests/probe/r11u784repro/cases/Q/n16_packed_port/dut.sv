// pass 784 grid Q: control of n04 on a packed port `[5:1]` (§ ndaRangeQueryFold216's ground)
module dut (input logic [5:1] a, output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
