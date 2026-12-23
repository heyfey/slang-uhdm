package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;
  localparam rec_t CFA [2] = '{ '{ hd: 8'd3, fld: int'(7), tl: 1'b1 }, '{ hd: 8'd4, fld: sel_e'(2), tl: 1'b0 } };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q, output logic [12:0] r);
  assign q = CFA[0];
  assign r = CFA[1];
endmodule
