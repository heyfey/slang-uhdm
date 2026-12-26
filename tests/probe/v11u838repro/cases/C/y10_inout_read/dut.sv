module top(inout enum logic [1:0] {A, B} p, output logic o);
  assign o = (p == B);
endmodule
