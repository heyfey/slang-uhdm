module top(output logic [11:0] o);
  enum bit [2:0] {K0, K1, K2} [3:0] kv;
  assign kv = '0;
  assign o = kv;
endmodule
