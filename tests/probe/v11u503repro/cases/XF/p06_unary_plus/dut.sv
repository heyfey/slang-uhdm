module top(output logic [7:0] o);
  assign o = (+8'd1) ^ 8'd3;
endmodule
