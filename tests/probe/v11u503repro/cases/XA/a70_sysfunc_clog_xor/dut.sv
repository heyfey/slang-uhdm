module top(output logic [7:0] o);
  assign o = $clog2(16) ^ 8'd1;
endmodule
