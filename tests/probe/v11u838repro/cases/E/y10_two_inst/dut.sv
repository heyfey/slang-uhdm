module sub(input enum logic [1:0] {A, B} p, output logic o);
  assign o = p[0];
endmodule
module top(output logic o1, output logic o2);
  sub u1(.p(), .o(o1));
  sub u2(.p(), .o(o2));
endmodule
