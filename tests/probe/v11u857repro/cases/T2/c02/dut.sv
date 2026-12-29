module sub(input a, output y);
  parameter d = 3;
  assign #(d) y = a;
endmodule
module top(input a, output y, z);
  sub #(.d(7)) u1(a, y);
  sub u2(a, z);
endmodule
