module top(input a, output o);
  bit [1:0] q;
  always @* q = {a, a};
  assign o = q[0];
endmodule
