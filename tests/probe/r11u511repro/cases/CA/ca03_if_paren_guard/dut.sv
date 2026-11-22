// § condPredCompAnd511
module top();
  typedef union tagged {
    struct { bit [3:0] val1, val2; } a;
    struct { bit [7:0] val1, val2; } b;
    void n;
  } u;
  u tmp;
  bit [3:0] val;
  int x;
  initial if (tmp matches tagged a '{.v, 0} &&& (v > 2)) x = v; else x = 0;
endmodule
