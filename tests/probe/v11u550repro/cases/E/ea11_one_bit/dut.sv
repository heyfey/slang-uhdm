// v11u550 E/ea11_one_bit
module top(output logic o);
  enum {A = 0, B} e;
  assign o = B;
endmodule
