module top(input logic [7:0] a, b, output logic z);
  assign z = a inside {[(b + 8'd1) +/- 8'd2]};
endmodule
