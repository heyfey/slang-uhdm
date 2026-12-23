module top(output int o);
  typedef struct {int a; int b;} pr_t;
  localparam pr_t P[2] = '{0:'{1, 2}, 1:'{3, 4}};
  assign o = P[0].a;
endmodule
