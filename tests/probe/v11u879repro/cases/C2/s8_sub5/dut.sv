module top(output logic signed [7:0] o);
  parameter real P = 2.0;
  parameter K = 2;
  assign o = P - 5;
endmodule
