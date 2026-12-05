package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef enum bit [1:0] {BS_A, BS_B} bsel_e;
  typedef enum {QA, QB, QC} q_e;
  typedef sel_e sel2_e;
  typedef int myint_t;
  typedef bit mybit_t;
  typedef logic [3:0] nib_t;
  localparam int PV = 6;
  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, fld: longint'(32'hFFFF_FFFF + 1), tl: 1'b1 };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q);
  assign q = CFG;
endmodule
