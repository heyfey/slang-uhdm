module c #(parameter I = 0) (output logic y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  assign y = K0[I];
endmodule
module top(output logic y1, y2);
  c #(.I(1)) u1(y1);
  c #(.I(2)) u2(y2);
endmodule
