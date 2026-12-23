// v11u530 attack PD: a dimensioned localparam inside a generate block
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter bit EN = 1) (output logic o);
  if (EN) begin : g
    localparam bit [Cfg.B-1:0] P = '1;
    assign o = P[0];
  end
endmodule
module top(output logic o);
  sub u(.o(o));
endmodule
