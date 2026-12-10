module top(output logic [1:0] o);
  enum logic [1:0] {K0 = 'b0, K1 = 'b1, K2} kv;
  assign kv = K2;
  assign o = kv;
endmodule
