module top(output logic [63:0] o);
  parameter real P = 2.0;
  parameter K = 2;
  assign o = P * 1000;
endmodule
