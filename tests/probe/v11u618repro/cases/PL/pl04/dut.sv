module top(output logic signed [7:0] o);
  parameter logic signed [7:0] P = -(8'sd5 / 0);
  assign o = P;
endmodule
