package sbp;
  typedef struct packed { logic [7:0] pc; logic [4:0] rd; } sbe_t;
endpackage
module inner #(parameter type sbe_t = sbp::sbe_t) (input logic [13:0] d, output logic [12:0] q);
  typedef struct packed { logic issued; sbe_t sbe; } mem_t;
  mem_t m;
  assign m = d;
  assign q = m.sbe;
endmodule
module dut(input logic [13:0] d, output logic [12:0] q);
  inner i1 (.d(d), .q(q));
endmodule
