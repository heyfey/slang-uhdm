// § patternVarNoBind511
module top();
  typedef union tagged {
    struct { bit [3:0] val1, val2; } a;
    struct { bit [7:0] val1, val2; } b;
    void n;
  } u;
  u tmp;
  bit [3:0] val;
  int x;
  logic [3:0] v;
  initial if (tmp matches tagged a '{4'd0, .v}) x = v;
endmodule
