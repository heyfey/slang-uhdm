module top(output [7:0] o);
  parameter logic signed [3:0] P = 4'b1x0x;
  assign o = P;
endmodule
