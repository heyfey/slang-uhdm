module sub(input logic signed [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: -1}), .o(o));
endmodule
