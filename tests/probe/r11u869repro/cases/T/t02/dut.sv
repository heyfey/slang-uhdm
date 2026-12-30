module top(input logic [7:0] a, output logic z);
  assign z = a inside {[100 +/- 5]};
endmodule
