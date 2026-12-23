// v11u550 E/ea07_partsel_target
module top(output logic [31:0] o);
  enum {A = 1, B} e;
  assign o[7:0] = B;
  assign o[31:8] = A;
endmodule
