// v11u550 E/ea02_narrow_target
module top(output logic [1:0] o);
  enum {A = 10, B} e;
  assign o = B;
endmodule
