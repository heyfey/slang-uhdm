module sub(input logic [15:0] t, output logic [15:0] y);
  logic [3:0] x = 8'h42;
  assign y = x ^ t;
endmodule
module top(input logic [15:0] t, output logic [15:0] y, output logic [15:0] z);
  sub u1(.t(t), .y(y));
  sub u2(.t(t), .y(z));
endmodule
