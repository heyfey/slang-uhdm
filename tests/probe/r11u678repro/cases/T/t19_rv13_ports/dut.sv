module top (output int y);
  typedef struct { int k; int data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  assign y = acc.data;
endmodule
