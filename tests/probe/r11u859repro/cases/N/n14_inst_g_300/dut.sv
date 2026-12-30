module sub;
  if (1) begin : g
    wire [7:0] w = 300;
  end
endmodule
module top;
  sub u1();
  sub u2();
endmodule
