module top(input enum logic [1:0] {A = 2'b01, B = 2'b10} p, output logic o);
  assign o = (p == B);
endmodule
