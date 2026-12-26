module sub(input enum logic [1:0] {A, B} p, output logic o);
  assign o = (p == A);
endmodule

module top(output logic o);
  sub u(.p(), .o(o));
endmodule
