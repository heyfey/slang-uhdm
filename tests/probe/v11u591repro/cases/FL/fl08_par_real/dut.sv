module dut(output logic o);
  parameter real P = 1.0e10;
  real a;
  assign a = P;
  assign o = 1'b0;
endmodule
