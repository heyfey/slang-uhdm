module sub(d, o);
  input reg [7:0] d [4];
  output o;
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 0}), .o(o));
endmodule
