module top(output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  localparam col_t PC = GRN;
  assign bus[1:0] = PC;
endmodule
