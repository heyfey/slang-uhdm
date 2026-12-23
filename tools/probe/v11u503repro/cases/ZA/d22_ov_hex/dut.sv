module child #(parameter logic [15:0] F = 0) (output logic [15:0] o);
  assign o = F;
endmodule
module top(output logic [15:0] o);
  child #(.F(8'hx1)) c(.o(o));
endmodule
