module top(input logic [7:0] a, b, output logic z);
  assign z = a inside {[b : 8'd12], [8'd10 +/- b]};
endmodule
