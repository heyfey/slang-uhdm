package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(input logic [5:0] i, output logic [5:0] o);
  typedef struct packed { logic [$bits(pkg::st_t)-1:0] f; } s_t;
  s_t v;
  assign v = i; assign o = v;
endmodule
