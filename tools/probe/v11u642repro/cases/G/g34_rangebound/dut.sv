package conf_pkg;
  typedef struct packed { int unsigned Wd; int unsigned Dp; } conf_t;
  localparam conf_t Dflt = '{Wd: 32'd12, Dp: 32'd8};
  localparam conf_t Alt = '{Wd: 32'd10, Dp: 32'd6};
endpackage

module dut #(parameter conf_pkg::conf_t Cf = '{Wd: 32'd12, Dp: 32'd8}) (input logic s, output logic [11:0] o);
  localparam logic [11:0] L = Cf.Wd'(5);
  logic [Cf.Wd'(3):0] r;
  assign r = '0;
  assign o = s ? L : Cf.Wd'(9);
endmodule
