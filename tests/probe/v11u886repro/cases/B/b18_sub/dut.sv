module top(input a, output y);
  mid m(.a(a), .y(y));
endmodule
module mid(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
