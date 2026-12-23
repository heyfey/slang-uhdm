module top(output logic [3:0] o);
  enum logic [1:0] {K0 = 'b0, K1 = 'b1} [1:0] kv;
  assign kv[0] = K1;
  assign kv[1] = K0;
  assign o = kv;
endmodule
