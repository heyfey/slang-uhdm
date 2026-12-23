// v11u530 attack PV: a member-read whose base name is declared both as a port parameter and in a generate block
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter pk::cfg_t Cfg = pk::C, parameter D = Cfg.A) (output logic [7:0] o, output logic [7:0] p);
  assign o = D;
  if (1) begin : g
    localparam pk::cfg_t Cfg = '{A: 7, B: 7};
    localparam E = Cfg.A;
    assign p = E;
  end
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
  sub u(.o(o), .p(p));
endmodule
