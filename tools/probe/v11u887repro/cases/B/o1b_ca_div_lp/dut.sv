module top();
  localparam wr = 4;
  localparam rd = 2;
  wire [5:0] u;
  assign u = wr / rd - 1;
endmodule
