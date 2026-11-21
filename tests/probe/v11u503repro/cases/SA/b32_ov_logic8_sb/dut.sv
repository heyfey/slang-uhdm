module child #(parameter logic signed [7:0] F = 0) (output logic [7:0] o);
  assign o = F;
endmodule
module top(output logic [7:0] o);
  child #(.F(4'sb1010)) c(.o(o));
endmodule
