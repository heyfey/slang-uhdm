module top(output int o);
  typedef struct packed {int a; int b;} pr_t;
  pr_t [1:0] va;
  assign va = '{0:'{1, 2}, 1:'{3, 4}};
  assign o = va[0].a;
endmodule
