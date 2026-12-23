// a typedef bound reads a member of a struct parameter overridden by the instantiating module
package q;
  typedef struct packed { int unsigned w; int unsigned v; } cfg_t;
  localparam cfg_t Cfg = '{w: 12, v: 5};
endpackage
module sub #(parameter q::cfg_t K = '0) (output logic [31:0] n);
  typedef logic [K.w-1:0] t_t;
  typedef struct packed { t_t a; logic b; } e_t;
  localparam int unsigned NB = $bits(e_t);
  assign n = NB;
endmodule
module dut (output logic [31:0] n);
  sub #(.K(q::Cfg)) u (.n(n));
endmodule
