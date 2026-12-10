module top(output logic [1:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  assign o = GRN;
endmodule
