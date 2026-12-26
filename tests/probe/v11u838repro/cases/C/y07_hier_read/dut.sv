module sub(input enum logic [1:0] {A, B} p, output logic o);
  assign o = p[0];
endmodule
module top(output logic [1:0] o);
  logic x;
  sub u(.p(), .o(x));
  assign o = u.B;
endmodule
