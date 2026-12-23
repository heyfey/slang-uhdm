module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  typedef struct packed {logic [7:0] f; logic [7:0] g;} s_t;
  s_t s;
  assign s.f = '{7: a[0], default: a[1]};
  assign s.g = b;
  assign y = s.f;
endmodule
