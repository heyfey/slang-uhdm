module sub(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 8'd3 - 8'd1}), .o(o));
endmodule
