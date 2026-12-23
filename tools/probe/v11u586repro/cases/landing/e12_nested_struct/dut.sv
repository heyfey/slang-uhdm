package cfg_pkg;
  typedef struct packed { logic [3:0] fld; logic tl; } in_t;
  typedef struct packed { logic [7:0] hd; in_t in; } rec_t;
  localparam rec_t CFG = '{ hd: 8'd3, in: '{ fld: int'(7), tl: 1'b1 } };
endpackage
module dut import cfg_pkg::*; (output logic [12:0] q);
  assign q = CFG;
endmodule
