package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
  localparam K4 = 4'(9);
  localparam K16 = 16'(300);
endpackage
module top(output logic [15:0] x, output logic [3:0] y);
  import pk::*;
  assign x = K16;
  assign y = K4;
endmodule
