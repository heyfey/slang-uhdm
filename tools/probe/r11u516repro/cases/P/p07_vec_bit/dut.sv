module top(output logic o1);
  localparam logic [15:0] P = 16'h00F0;
  assign o1 = P[5];
endmodule
