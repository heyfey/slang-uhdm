package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

interface ifc #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) ();
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  logic [11:0] v;
  assign v = Q.lo;
endinterface
module dut (output logic [11:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
