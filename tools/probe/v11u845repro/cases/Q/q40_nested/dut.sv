module leaf(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule
module sub(output logic o);
  leaf l0(.d('{default: 8'h07}), .o(o));
endmodule

module top(output logic o);
  sub u0(.o(o));
endmodule
