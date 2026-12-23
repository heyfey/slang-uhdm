package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;
  localparam rec_t CFG = '{ fld: int'(7), default: '0 };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q);
  assign q = CFG;
endmodule
