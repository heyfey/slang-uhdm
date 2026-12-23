module sub(output logic [7:0] o);
  enum logic [1:0] {A = 2'd1, B = 2'd2} [3:0] v;
  assign v[0] = A;
  assign o = v;
endmodule
module top(output logic [7:0] o);
  if (1) begin : g
    sub u1(.o(o));
  end
endmodule
