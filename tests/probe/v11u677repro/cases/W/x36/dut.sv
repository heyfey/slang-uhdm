module m #(parameter N = 2, parameter W = 4, parameter [N-1:0][W-1:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m #(.P(8'h3c)) u(.o(o));
endmodule
