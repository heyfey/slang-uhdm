module sub(input enum logic [1:0] {A, B} p, output logic o);
  assign o = (p == B);
endmodule
module top2(output logic o);
  sub u(.p(), .o(o));
endmodule
