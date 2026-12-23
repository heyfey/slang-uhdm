module top(output logic [3:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  logic [3:0] ua [0:1];
  assign ua[1][1:0] = GRN;
  assign ua[1][3:2] = '0;
  assign ua[0] = '0;
  assign o = ua[1];
endmodule
