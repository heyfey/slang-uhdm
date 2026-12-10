package regs;
  parameter int W = 4;
  typedef union packed {logic [1:0] f; logic [1:0] g;} rec_u;
  typedef rec_u [W-1:0] recs_t;
  typedef struct packed {recs_t m; logic z;} top_s;
endpackage
module dut;
  regs::top_s q;
endmodule
