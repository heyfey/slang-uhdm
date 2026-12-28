module sub(d, o);
  input reg d [4];
  output o;
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 1}), .o(o));
endmodule
