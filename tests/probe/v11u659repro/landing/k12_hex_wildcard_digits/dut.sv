package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
  localparam HX = 16'hx?z5;
  localparam HY = 12'(12'h?a?);
endpackage
module top(input logic [15:0] a, output logic o);
  import pk::*;
  assign o = (a inside {HX}) ^ (a[11:0] inside {HY});
endmodule
