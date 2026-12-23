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
  initial unique casez (tmp) matches
    tagged a '{.v, 4'b1?0?} : x = v;
    tagged n : x = 0;
  endcase
endmodule
