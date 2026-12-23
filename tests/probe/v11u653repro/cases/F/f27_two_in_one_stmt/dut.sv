module top(output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  assign bus[1:0] = GRN, bus[3:2] = BLU;
endmodule
