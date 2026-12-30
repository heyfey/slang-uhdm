module top(input logic [7:0] a, output logic z);
  assign z = a inside {8'd3, [8'd10 +/- 8'd2]};
endmodule
