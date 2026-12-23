module top(output logic [1:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  col_t arr [0:3];
  assign arr[2] = GRN;
  assign o = arr[2];
endmodule
