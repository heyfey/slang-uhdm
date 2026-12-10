module top(output logic [3:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  logic hi, lo;
  assign {hi, lo} = BLU;
  assign o = {2'b0, hi, lo};
endmodule
