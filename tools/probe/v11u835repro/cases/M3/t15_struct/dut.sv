module top(input logic [15:0] t, output logic [15:0] y);
  typedef struct packed {logic [1:0] a; logic [1:0] b;} s_t;
  s_t x = 8'h42;
  assign y = x ^ t;
endmodule
