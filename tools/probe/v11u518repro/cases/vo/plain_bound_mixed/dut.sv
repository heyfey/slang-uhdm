typedef struct packed { int unsigned W; } cfg_t;
module m #(parameter cfg_t C = '{W: 8}, parameter int K = 2)(input logic [15:0] d, output logic [7:0] y);
  typedef struct packed { logic [15:0] f; } r_t;
  r_t r; assign r.f = d; assign y = r.f[K+C.W-3:K-2]; endmodule
module top(input logic [15:0] d, output logic [7:0] y); m u(.d(d), .y(y)); endmodule
