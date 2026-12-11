module m #(parameter [0:0][7:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m #(.P({12'b1???})) u(.o(o));
endmodule
