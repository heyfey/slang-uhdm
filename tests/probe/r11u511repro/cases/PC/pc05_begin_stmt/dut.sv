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
  initial case (tmp) matches
    tagged a '{.v, .*} : begin x = v; val = v; end
    tagged b .* : ;
  endcase
endmodule
