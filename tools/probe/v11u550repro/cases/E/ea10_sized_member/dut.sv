// v11u550 E/ea10_sized_member
module top(output logic [15:0] o);
  enum logic [3:0] {A = 4'd1, B = 4'd9} e;
  assign o = B;
endmodule
