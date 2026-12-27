module top(input a, output o);
  logic [1:0] q;
  assign q = {a, a};
  assign o = q[0];
endmodule
