module sub(input logic [1:0] i, output logic [1:0] q);
  assign q = i;
endmodule
module top(output logic [1:0] q);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  sub u(.i(GRN), .q(q));
endmodule
