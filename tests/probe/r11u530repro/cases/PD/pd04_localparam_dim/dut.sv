// r11u530 grid PD: a localparam's packed dimension reads the member
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C) (output logic o);
  localparam logic [Cfg.B-1:0] L = '1;
  assign o = 1'b0;
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
