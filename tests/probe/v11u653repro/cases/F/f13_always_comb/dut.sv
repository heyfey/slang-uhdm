module top(output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  always_comb bus[1:0] = GRN;
endmodule
