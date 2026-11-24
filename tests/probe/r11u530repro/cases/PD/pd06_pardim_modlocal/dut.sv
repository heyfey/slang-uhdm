// r11u530 grid PD: the struct parameter a module localparam with a pattern value
module sub #(parameter int K = 1) (output logic o);
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t Cfg = '{A: 4, B: 3};
  localparam bit [Cfg.B-1:0] P = '1;
  assign o = 1'b0;
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
