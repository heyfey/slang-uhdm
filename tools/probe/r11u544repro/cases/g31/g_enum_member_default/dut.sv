module dut (input logic [1:0] i, output logic [3:0] o);
  typedef enum logic [1:0] { SelA = 2'b00, SelC = 2'b10 } sel_e;
  typedef struct packed { logic [1:0] f; sel_e e; } d_t;
  localparam d_t Def = '{f: 2'b01, e: SelC};
  d_t ae[4];
  always_comb ae = '{default: Def};
  assign o = ae[i];
endmodule
