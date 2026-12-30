module top(input logic [7:0] a, b, c, output logic z);
  assign z = a inside {[b +/- c]};
endmodule
