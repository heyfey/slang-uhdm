interface ifc(input enum logic [1:0] {A, B} p);
  logic o;
  assign o = (p == B);
endinterface
module sub(input enum logic [1:0] {C, D} q, output logic o);
  assign o = (q == D);
endmodule
module top(output logic o);
  ifc i(.p());
  sub u(.q(), .o(o));
endmodule
