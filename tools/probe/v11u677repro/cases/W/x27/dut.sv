module m #(parameter [1:0][3:0] P = 8'h00, parameter [1:0][3:0] R = 8'h11) (output logic [7:0] o);
  assign o = P ^ R;
endmodule
module top(output logic [7:0] o);
  m #(.P(8'hff)) u(.o(o));
endmodule
