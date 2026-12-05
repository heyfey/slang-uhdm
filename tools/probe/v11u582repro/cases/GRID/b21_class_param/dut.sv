class C #(parameter real P = 3.0);
  real x = P;
endclass
module top (output logic [31:0] q);
  C #() c;
  assign q = 1;
endmodule
