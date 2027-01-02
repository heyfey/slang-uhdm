module sub(input a, output b);
  reg [3:0] rg;
  if (1) begin : g
    buf #rg n (b, a);
  end
endmodule
module top(input a, output b, c);
  sub u1(a, b);
  sub u2(a, c);
endmodule
