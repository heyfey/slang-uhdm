module top(output logic u);
  parameter [3:0] val0 = 4'b0000;
  assign u = $isunknown(val0);
endmodule
