package p;
  class grid;
    rand int n[4];
    rand int m[4][4];
    constraint c {
      foreach (n[i]) {
        foreach (m[i, j]) {
          m[i][j] < 10;
        }
      }
    }
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
