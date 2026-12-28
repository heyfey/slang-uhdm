module top(output logic u);
  parameter [3:0] val0 = 4'b000x;
  assign u = val0[0];
endmodule
