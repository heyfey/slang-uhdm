module top(output logic [31:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  logic [3:0][7:0] mm;
  assign mm[1][3:2] = GRN;
  assign o = mm;
endmodule
