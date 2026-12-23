module top;
  typedef logic [3:0] v_t;
  typedef struct { v_t k; logic [7:0] data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
