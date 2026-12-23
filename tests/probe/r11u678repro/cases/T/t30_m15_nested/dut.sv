module top;
  typedef struct packed { logic [3:0] a; } in_t;
  typedef struct { in_t k; logic [7:0] data; } op_t;
  typedef op_t op2_t;
  op2_t acc;
  int x;
  assign x = int'(acc.data);
endmodule
