// § patternCaseItems511
module top();
  typedef union tagged {
    struct { bit [3:0] val1, val2; } a;
    struct { bit [7:0] val1, val2; } b;
    void n;
  } u;
  u tmp;
  bit [3:0] val;
  int x;
  initial casex (tmp) matches
    tagged a '{.v, 0} &&& v > 4'd2 : x = v;
    default : x = 1;
  endcase
endmodule
