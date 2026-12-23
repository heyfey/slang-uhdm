module child #(parameter logic [7:0] F = 0) (output logic [7:0] o);
  assign o = F;
endmodule
module top(output logic [7:0] o);
  child #(.F(2'bx1)) c(.o(o));
endmodule
