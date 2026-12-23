module top;
  typedef enum logic [1:0] {A, B} e_t;
  typedef struct { e_t k; logic [7:0] data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
