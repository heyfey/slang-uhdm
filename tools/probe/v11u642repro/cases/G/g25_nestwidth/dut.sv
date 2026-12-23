package conf_pkg;
  typedef struct packed { int unsigned Wd; } sub_t;
  typedef struct packed { sub_t Sb; int unsigned Dp; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Sb: '{Wd: 32'd12}, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Sb.Wd'(5), hi: Cf.Sb.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
