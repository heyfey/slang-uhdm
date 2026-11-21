module top(output logic [7:0] o);
  parameter P = 8'd6 ^ 8'd3;
  assign o = P;
endmodule
