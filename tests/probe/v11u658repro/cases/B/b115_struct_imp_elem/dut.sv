package regs;
  parameter int W = 4;
  typedef struct packed {logic [1:0] f;} rec_s;
  typedef rec_s [W*2-1:0] recs_t;
endpackage
module dut;
  import regs::*;
  recs_t q;
endmodule
