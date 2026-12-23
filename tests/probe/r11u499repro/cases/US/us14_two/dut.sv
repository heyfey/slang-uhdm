module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o1, o2);
  sub #(.P(6'h21)) u1(o1);
  sub #(.P(33)) u2(o2);
endmodule
