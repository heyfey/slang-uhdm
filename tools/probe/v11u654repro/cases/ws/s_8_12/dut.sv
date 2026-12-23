module sub #(parameter int W = 4);
  typedef enum logic [W-1:0] {A0, A1, A2} k_t;
  typedef struct {k_t kind; string s;} rec_t;
  rec_t r = '{A2, "ab"};
endmodule
module top;
  sub #(8) a();
  sub #(12) b();
endmodule
