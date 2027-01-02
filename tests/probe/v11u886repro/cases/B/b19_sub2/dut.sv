module top(input a, output y);
  mid m1(.a(a), .y(y));
  mid m2(.a(a), .y());
endmodule
module mid(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
