// v11u550 E/ea01_logic4_to8
module top(output logic [7:0] o);
  enum logic [3:0] {A = 4'h3, B} e;
  assign o = B;
endmodule
