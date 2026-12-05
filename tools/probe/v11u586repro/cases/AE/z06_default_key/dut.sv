package cfg_pkg;
  typedef struct packed { logic [3:0] fa; logic [3:0] fb; } rec_t;
  localparam rec_t CFG = '{ default: int'(5) };
endpackage
module dut import cfg_pkg::*; (output logic [7:0] q);
  assign q = CFG;
endmodule
