module top(output logic [7:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  col_t [3:0] pk;
  assign pk[1] = BLU;
  assign o = pk;
endmodule
