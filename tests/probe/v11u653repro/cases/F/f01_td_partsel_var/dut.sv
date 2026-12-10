module top(output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  assign bus[3:2] = GRN;
  assign bus[7:4] = '0;
  assign bus[1:0] = '0;
endmodule
