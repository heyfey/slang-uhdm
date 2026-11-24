// v11u530 attack PV: a member-read parameter passed as an override actual
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module leaf #(parameter int W = 1) (output logic [7:0] o); assign o = W; endmodule
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A) (output logic [7:0] o);
  leaf #(.W(D)) l(.o(o));
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
