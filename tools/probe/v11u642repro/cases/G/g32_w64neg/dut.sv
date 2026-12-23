package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd64, Dp: 32'd8}) (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] lo; logic [63:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(-1), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
