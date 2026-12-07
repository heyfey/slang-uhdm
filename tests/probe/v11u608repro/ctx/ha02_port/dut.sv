module top(input logic [15:0] i, output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  a_t [1:0] x;
  assign x = i; assign o = x;
endmodule
