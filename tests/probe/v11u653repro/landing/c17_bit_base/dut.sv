module top(output logic [7:0] o);
  enum bit [2:0] {A = 3'd1, B = 3'd5} [1:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v;
endmodule
