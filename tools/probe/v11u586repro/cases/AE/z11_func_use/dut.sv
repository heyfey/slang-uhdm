package cfg_pkg;
  typedef enum logic [1:0] {SEL_A, SEL_B, SEL_C} sel_e;
  typedef struct packed { logic [7:0] hd; logic [3:0] fld; logic tl; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, fld: int'(7), tl: 1'b1 };
  function automatic logic [3:0] get_fld();
    return CFG.fld;
  endfunction
endpackage
module dut import cfg_pkg::*; (output logic [3:0] q);
  assign q = get_fld();
endmodule
