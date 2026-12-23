// a typedef bound reads a member of a struct parameter; the typedef types a variable only
package q;
  typedef struct packed { int unsigned w; int unsigned v; } cfg_t;
  localparam cfg_t Cfg = '{w: 12, v: 5};
endpackage
module dut #(parameter q::cfg_t K = q::Cfg) (input logic [11:0] d, output logic [11:0] o);
  typedef logic [K.w-1:0] t_t;
  t_t r;
  assign r = d;
  assign o = r;
endmodule
