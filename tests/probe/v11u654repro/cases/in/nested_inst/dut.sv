module leaf;
  typedef enum logic [5:0] {A0, A1, A2} k_t;
  typedef struct {k_t kind; string s;} rec_t;
  rec_t r = '{A1, "q"};
endmodule
module mid;
  leaf l();
endmodule
module top;
  mid m1();
  mid m2();
endmodule
