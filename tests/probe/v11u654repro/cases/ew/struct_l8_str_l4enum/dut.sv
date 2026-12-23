module top;
  typedef enum logic [3:0] {A0, A1, A2} k_t;
  typedef struct {logic [7:0] a; string s;} rec_t;
  rec_t r = '{A2, "x"};
endmodule
