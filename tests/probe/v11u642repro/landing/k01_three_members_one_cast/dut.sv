package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  typedef struct packed { logic [11:0] lo; logic [11:0] mid; logic [11:0] hi; } tr_t;
  localparam tr_t Q = '{lo: 12'd1, mid: Cf.Wd'(5), hi: 12'd3};
  assign o = s ? Q.mid : Q.hi;
endmodule
