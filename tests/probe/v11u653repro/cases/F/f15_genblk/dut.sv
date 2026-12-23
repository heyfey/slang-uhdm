module top(output logic [7:0] bus);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  if (1) begin : g
    assign bus[1:0] = GRN;
  end
endmodule
