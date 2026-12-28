module sub(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 8'h00}), .o(o));
  sub u1(.d('{default: 8'h02}), .o());
endmodule
