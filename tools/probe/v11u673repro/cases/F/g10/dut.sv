module top;
  typedef struct {int a; byte b;} s1_t;
  typedef struct {byte b; int a;} s2_t;
  int r;
  initial begin
    r = 0;
    if (type(s1_t) == type(s2_t)) r = 1;
  end
endmodule
