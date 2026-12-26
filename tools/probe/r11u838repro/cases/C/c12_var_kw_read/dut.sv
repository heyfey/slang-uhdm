module top(input var enum logic [1:0] {A, B} p, output logic o);
  assign o = (p == A);
endmodule
