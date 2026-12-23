module top(input logic c, output logic [7:0] o);
  assign o = c ? (8'd6 ^ 8'd3) : 8'd0;
endmodule
