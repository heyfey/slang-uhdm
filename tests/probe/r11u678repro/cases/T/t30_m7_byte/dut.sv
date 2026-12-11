module top;
  typedef struct { byte k; byte data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
