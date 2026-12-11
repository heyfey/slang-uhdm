module m #(parameter N = 2, parameter [N-1:0][3:0] P = '0) (output logic [2*N-1:0] o);
  assign o = '0;
endmodule
module top(output logic [5:0] o);
  m #(.N(3)) u(.o(o));
endmodule
