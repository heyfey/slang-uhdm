module top;
  typedef enum logic [3:0] {A1 = 'hA, A2} k_t;
  typedef enum logic [1:0] {B1 = 'b10, B2} j_t;
  typedef struct { k_t k; j_t j; } rec_t;
  rec_t r = '{A2, B1};
endmodule
