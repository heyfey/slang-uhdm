// § hpSelOpHierPathRender518: grid hpo case ps_plain_param (tools/probe/r11u518repro/README.md)
module top #(parameter int N = 4)(input logic [15:0] x, output logic [3:0] y);
  typedef struct packed { logic [15:0] f; } s_t; s_t s; assign s.f = x;
  assign y = s.f[N-1:0];
endmodule
