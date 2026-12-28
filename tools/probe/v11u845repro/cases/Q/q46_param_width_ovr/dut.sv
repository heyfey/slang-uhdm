module sub #(parameter int W = 8) (input logic [W-1:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub #(.W(4)) u0(.d('{default: 1}), .o(o));
endmodule
