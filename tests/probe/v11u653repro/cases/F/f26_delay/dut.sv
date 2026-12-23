module top(output wire [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  assign #1 bus[1:0] = GRN;
endmodule
