module top(output logic [11:0] o);
  typedef enum bit [2:0] {K0, K1, K2} k_t;
  k_t [3:0] kv;
  assign kv = '0;
  assign o = kv;
endmodule
