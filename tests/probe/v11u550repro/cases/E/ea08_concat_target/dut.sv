// v11u550 E/ea08_concat_target
module top(output logic [15:0] o1, output logic [15:0] o2);
  enum {A = 1, B} e;
  assign {o1, o2} = B;
endmodule
