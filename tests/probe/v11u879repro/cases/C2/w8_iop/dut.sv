module top(output logic [7:0] o);
  parameter real P = 2.0;
  parameter K = 2;
  assign o = K * 1000;
endmodule
