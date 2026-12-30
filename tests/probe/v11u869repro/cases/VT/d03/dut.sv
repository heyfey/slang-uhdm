module top(input logic [7:0] a, output logic z);
  assign z = a inside {['d100 +/- 'd5]};
endmodule
