package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;
  parameter rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  parameter rec_t CFE = '{ hd: 8'd3, fld: sel_e'(2), tl: 1'b1 };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFG;
  assign r = CFE;
endmodule
