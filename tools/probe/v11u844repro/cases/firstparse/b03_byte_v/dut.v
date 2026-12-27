module top(input a, output o);
  byte q;
  always @* q = {7'd0, a};
  assign o = q[0];
endmodule
