module sub(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  if (1) begin : G
    sub u0(.d('{default: 1}), .o(o));
  end
endmodule
