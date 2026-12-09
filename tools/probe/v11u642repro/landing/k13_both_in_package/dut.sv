package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Cf = '{Wd: 32'd12, Dp: 32'd8};
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
endpackage
module dut (input logic s, output logic [11:0] o);
  assign o = s ? conf_pkg::Q.lo : conf_pkg::Q.hi;
endmodule
