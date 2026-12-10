module top(output logic [3:0] o);
  enum logic [1:0] {KA = 2'd2, KB} [1:0] kv;
  assign kv[0] = KA;
  assign kv[1] = KB;
  assign o = kv;
endmodule
