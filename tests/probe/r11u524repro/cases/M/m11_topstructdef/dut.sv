package sbp;
  typedef struct packed { logic [7:0] pc; logic [4:0] rd; } sbe_t;
endpackage
module dut #(parameter type sbe_t = sbp::sbe_t) (input logic clk, input logic [12:0] d, output logic [12:0] q);
  typedef struct packed { logic issued; sbe_t sbe; } mem_t;
  mem_t m;
  always_ff @(posedge clk) m <= {1'b0, d};
  assign q = m.sbe;
endmodule
