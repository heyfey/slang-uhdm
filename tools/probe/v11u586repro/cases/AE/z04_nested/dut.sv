package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [3:0] fld; logic [1:0] es; } in_t;
  typedef struct packed { logic [7:0] hd; in_t inr; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, inr: '{ fld: int'(7), es: sel_e'(2) } };
endpackage
module dut import cfg_pkg::*; (output logic [13:0] q);
  assign q = CFG;
endmodule
