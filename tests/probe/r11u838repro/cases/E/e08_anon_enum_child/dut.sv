module sub(input enum {A} p, output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u(.p(), .o(o));
endmodule
