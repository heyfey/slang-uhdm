module sub(input logic [64:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 8'hA5}), .o(o));
endmodule
