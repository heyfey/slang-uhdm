module top(output [63:0] o);
  parameter PH = 8'hA5;
  localparam [31:0] R = PH;
  initial $display("%d", R);
  assign o = 0;
endmodule
