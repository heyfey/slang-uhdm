module top(input logic [7:0] a, output logic z);
  assign z = a inside {[8'd100 +/- 8'd5]};
endmodule
