module top(output logic o);
  parameter real P = 2.0;
  parameter K = 2;
  assign o = P * 100;
endmodule
