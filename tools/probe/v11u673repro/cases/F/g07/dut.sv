module top;
  typedef struct {string s;} ss1_t;
  typedef struct {string s;} ss2_t;
  int r;
  initial begin
    r = 0;
    if (type(ss1_t) == type(ss2_t)) r = 1;
  end
endmodule
