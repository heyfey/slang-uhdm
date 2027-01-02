module top(input a, output y);
  mid m(.a(a), .y(y));
endmodule
module mid(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  bar u1(.x(SR), .y(y), .a(a));
endmodule
module bar #(parameter Q = 0) (input [40:1] x, output y, input a);
endmodule
