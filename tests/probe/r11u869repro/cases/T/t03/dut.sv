module top(input logic [7:0] a, output logic z);
  assign z = a inside {[8'd50 +%- 8'd10]};
endmodule
