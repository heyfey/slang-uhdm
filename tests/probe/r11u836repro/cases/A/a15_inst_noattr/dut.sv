module sub(input a, output b);
  assign b = a;
endmodule
module top(input x, output y);

  sub u(.a(x), .b(y));
endmodule
