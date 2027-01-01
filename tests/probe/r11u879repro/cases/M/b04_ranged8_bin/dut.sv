module top(output [63:0] o);
  parameter PH = 4'b1010;
  localparam [7:0] R = PH;
  initial $display("%d", R);
  assign o = 0;
endmodule
