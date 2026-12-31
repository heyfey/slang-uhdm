package pk;
  parameter [31:0] PA = "wxyz";
  localparam signed [7:0] PB = "q";
  localparam PC = "plain";
endpackage
module top (output [31:0] o, output [7:0] p);
  import pk::*;
  localparam [15:0] L = "ab";
  assign o = PA;
  assign p = PB ^ L[7:0];
endmodule
