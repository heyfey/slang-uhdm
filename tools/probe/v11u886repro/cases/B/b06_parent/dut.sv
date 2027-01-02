module top(input a, output y);
  parameter A = 1'b1;
  mid #(.B(A)) m(.a(a), .y(y));
endmodule
module mid(input a, output y);
  parameter B = 1'b0;
  localparam [3:0] P = B;
  foo u1(.x(P), .y(y), .a(a));
endmodule
