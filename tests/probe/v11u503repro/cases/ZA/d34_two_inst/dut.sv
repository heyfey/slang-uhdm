module child #(parameter logic [7:0] F = 4'bx1) (output logic [7:0] o);
  assign o = F;
endmodule
module top(output logic [7:0] o1, o2);
  child c1(.o(o1));
  child #(.F(3'bz10)) c2(.o(o2));
endmodule
