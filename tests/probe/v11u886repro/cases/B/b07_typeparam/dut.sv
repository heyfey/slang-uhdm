module top(input a, input [15:0] v, output y);
  parameter type T = logic [1:0];
  parameter T A = 2'b01;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
