module sub(input logic [1:0][3:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 2}), .o(o));
endmodule
