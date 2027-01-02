module top(input a, output y);
  mid m(.a(a), .y(y));
  defparam m.SR = "AB";
endmodule
module mid(input a, output y);
  parameter S = "ABC";
  parameter [40:1] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
