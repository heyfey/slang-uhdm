module top(output logic [23:0] o);
  parameter [1:0][2:0][3:0] P = '0;
  assign o = P;
endmodule
