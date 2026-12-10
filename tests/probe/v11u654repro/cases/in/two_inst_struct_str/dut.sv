module sub;
  typedef enum logic [2:0] {A0, A1, A2} k_t;
  typedef struct {k_t kind; string s;} rec_t;
  rec_t r = '{A2, "ab"};
endmodule
module top;
  sub a();
  sub b();
  sub c();
endmodule
