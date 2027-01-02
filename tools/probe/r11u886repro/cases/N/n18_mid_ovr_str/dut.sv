module top(input a, output y);
  mid #(.A(1'b0)) m(.a(a), .y(y));
endmodule
module mid(input a, output y);
  parameter A = "ABC";
  localparam [40:1] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
