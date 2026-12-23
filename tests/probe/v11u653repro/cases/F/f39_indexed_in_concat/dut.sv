module top(output logic [7:0] bus);
  typedef enum logic [3:0] {RED, GRN = 4'd9, BLU} col_t;
  assign {bus[5 -: 2], bus[1:0]} = BLU;
  assign bus[7:6] = '0;
  assign bus[3:2] = '0;
endmodule
