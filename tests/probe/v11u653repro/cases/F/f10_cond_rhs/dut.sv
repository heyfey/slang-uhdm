module top(input logic s, output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  assign bus[1:0] = s ? RED : GRN;
endmodule
