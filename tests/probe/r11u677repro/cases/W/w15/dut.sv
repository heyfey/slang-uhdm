module m #(parameter [15:0] P = 16'h0) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m #(.P({12'b????})) u(.o(o));
endmodule
