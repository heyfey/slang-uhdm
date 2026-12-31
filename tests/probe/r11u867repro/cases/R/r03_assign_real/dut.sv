module top(output o);
  parameter p = 1'b0;
  assign o = (p == 12.12);
endmodule
