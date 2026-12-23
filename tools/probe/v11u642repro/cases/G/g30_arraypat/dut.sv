package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  localparam logic [1:0][11:0] Q = '{Cf.Wd'(5), Cf.Wd'(7)};
  assign o = s ? Q[0] : Q[1];
endmodule
