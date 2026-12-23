// § hpSelOpHierPathRender518: verifier grid vo case struct_param_bound (tools/probe/v11u518repro/README.md)
typedef struct packed { int unsigned W; int unsigned L; } cfg_t;
module m #(parameter cfg_t C = '{W: 8, L: 2})(input logic [15:0] d, output logic [7:0] y);
  typedef struct packed { logic [15:0] f; } r_t;
  r_t r; assign r.f = d; assign y = r.f[C.W-1:0]; endmodule
module top(input logic [15:0] d, output logic [7:0] y); m u(.d(d), .y(y)); endmodule
