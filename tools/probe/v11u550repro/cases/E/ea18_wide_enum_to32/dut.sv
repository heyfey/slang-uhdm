// v11u550 E/ea18_wide_enum_to32
module top(output logic [31:0] o);
  enum logic [39:0] {A = 40'h1_0000_0001, B} e;
  assign o = B;
endmodule
