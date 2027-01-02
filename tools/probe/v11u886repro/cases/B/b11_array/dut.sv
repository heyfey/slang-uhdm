module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1[1:0](.x(P), .y(), .a(a));
  assign y = a;
endmodule
