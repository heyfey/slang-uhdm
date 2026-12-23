package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

module chld #(parameter conf_pkg::conf_t Cf = conf_pkg::Dflt) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
module dut (input logic s, output logic [11:0] o1);
  localparam conf_pkg::conf_t Mine = '{Wd: 32'd10, Dp: 32'd2};
  chld #(.Cf(Mine)) u1 (.s(s), .o(o1));
endmodule
