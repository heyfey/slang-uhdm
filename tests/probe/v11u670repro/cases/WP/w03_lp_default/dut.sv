module top(output logic [71:0] a);
  localparam logic [71:0] P = '{default: 1'b1};
  assign a = P;
endmodule
