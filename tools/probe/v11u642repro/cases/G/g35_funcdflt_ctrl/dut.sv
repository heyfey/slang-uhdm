package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

package fp;
  function automatic conf_pkg::conf_t mk(int unsigned w);
    conf_pkg::conf_t r; r.Wd = w; r.Dp = 8; return r;
  endfunction
endpackage
module dut #(parameter conf_pkg::conf_t Cf = fp::mk(12)) (input logic s, output logic [11:0] o);
  typedef struct packed { logic [11:0] lo; logic [11:0] hi; } pr_t;
  localparam pr_t Q = '{lo: Cf.Wd'(5), hi: Cf.Wd'(7)};
  assign o = s ? Q.lo : Q.hi;
endmodule
