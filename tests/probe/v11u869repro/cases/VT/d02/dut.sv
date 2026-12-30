module top(input logic signed [7:0] a, output logic z);
  assign z = a inside {[-8'sd5 +/- 8'sd2]};
endmodule
