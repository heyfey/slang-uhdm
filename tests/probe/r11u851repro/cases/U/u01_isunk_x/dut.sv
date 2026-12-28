module top(output logic u);
  parameter [3:0] val0 = 4'b000x;
  assign u = $isunknown(val0);
endmodule
