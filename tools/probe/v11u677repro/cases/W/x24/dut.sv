module m #(parameter N = 2, parameter W = 4, parameter [1:0][3:0] P = 8'h5a) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m u(.o(o));
endmodule
