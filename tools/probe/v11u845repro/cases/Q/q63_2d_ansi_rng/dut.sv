module sub(input logic [7:0] d [0:1][3:0], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 1}), .o(o));
endmodule
