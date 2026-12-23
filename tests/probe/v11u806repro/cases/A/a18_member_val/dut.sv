module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  typedef struct packed {logic [3:0] f; logic [3:0] g;} s_t;
  s_t s;
  assign s = {a[3:0], b[3:0]};
  assign y = '{7: s.f[0], default: s.g[1]};
endmodule
