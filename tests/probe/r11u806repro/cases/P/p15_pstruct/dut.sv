module dut(input logic [7:0] a, output logic [7:0] y);
  typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
  s_t s;
  assign s = '{h: a[3:0], default: a[7:4]};
  assign y = s;
endmodule
