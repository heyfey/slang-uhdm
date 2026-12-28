module sub(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  for (genvar i = 0; i < 2; i++) begin : G
    sub u0(.d('{default: 1}), .o());
  end
  assign o = 1'b0;
endmodule
