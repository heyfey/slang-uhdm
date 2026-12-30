module top(input logic [7:0] a, output logic z);
  parameter logic [7:0] P = 8'd100;
  assign z = a inside {[P +/- 8'd5]};
endmodule
