module top;
  typedef struct {int a; int b;} in_t;
  typedef struct {in_t x; int y;} pr_t;
  pr_t v = '{x:'{1, 2}, y:3};
endmodule
