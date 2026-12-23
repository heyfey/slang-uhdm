module sub;
  logic [3:0] r;
endmodule
module top;
  typedef enum logic [1:0] {HA, HB = 2'd2} h_t;
  sub u();
  assign u.r[1:0] = HB;
endmodule
