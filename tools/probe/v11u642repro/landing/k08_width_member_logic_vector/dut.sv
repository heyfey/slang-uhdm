package conf_pkg;
  typedef struct packed { logic [31:0] Wd; logic [31:0] Dp; logic En; } conf_t;
endpackage
module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8, En: 1'b1}) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
