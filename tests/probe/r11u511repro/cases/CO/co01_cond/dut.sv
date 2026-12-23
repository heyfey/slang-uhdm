// § matchCondOp511
module top();
  typedef union tagged {
    struct { bit [3:0] val1, val2; } a;
    struct { bit [7:0] val1, val2; } b;
    void n;
  } u;
  u tmp;
  bit [3:0] val;
  int x;
  initial val = tmp matches tagged a '{4'b01zx, .v} ? 1 : 2;
endmodule
