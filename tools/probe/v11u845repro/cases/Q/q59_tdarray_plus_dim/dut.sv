typedef logic [7:0] arr_t [4];
module sub(input arr_t d [2], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 1}), .o(o));
endmodule
