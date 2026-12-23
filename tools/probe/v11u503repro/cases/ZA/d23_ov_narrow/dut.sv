module child #(parameter logic [1:0] F = 0) (output logic [1:0] o);
  assign o = F;
endmodule
module top(output logic [1:0] o);
  child #(.F(4'bx01x)) c(.o(o));
endmodule
