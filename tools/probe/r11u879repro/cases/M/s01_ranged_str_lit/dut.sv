module top(output [63:0] o);
  localparam [40:1] L1 = "TRUE";
  localparam [64:1] L2 = "T";
  localparam [8:1] L3 = "AB";
  localparam [32:1] L4 = "ABCD";
  localparam [39:0] L5 = "TRUE";
  localparam bit [39:0] L6 = "TRUE";
  localparam L7 = "TRUE";
  localparam [152:1] L8 = "ULTRASCALE";
  assign o = L1 ^ L2 ^ L3 ^ L4 ^ L5 ^ L6 ^ L7 ^ L8;
endmodule
