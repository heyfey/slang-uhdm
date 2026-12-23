module top;
  typedef struct {int a;} u1_t;
  typedef struct {int a; int b;} u2_t;
  int r;
  initial begin
    r = 0;
    if (type(u1_t) == type(u2_t)) r = 1;
  end
endmodule
