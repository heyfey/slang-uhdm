// v11u530 attack PV: a localparam initialised by a member of a body localparam struct
package pk;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t C = '{A: 4, B: 3};
endpackage
module sub #(parameter int K = 3) (output logic [7:0] o);
  localparam pk::cfg_t L = '{A: K, B: 2};
  localparam D = L.A;
  assign o = D;
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
