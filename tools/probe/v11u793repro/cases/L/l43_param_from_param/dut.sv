module top(output [7:0] o);
  parameter R = 4'b1x0x;
  parameter P = R;
  assign o = P;
endmodule
