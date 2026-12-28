module top(output logic [2:0] u);
  parameter [3:0] val0 = 4'b000x;
  assign u = $countones(val0);
endmodule
