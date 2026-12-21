package p;
  class grid;
    int n[4];
    int m[4][4];
    int total;
    function void sum();
      foreach (n[j]) begin
        foreach (m[i, j]) begin
          total += m[i][j];
        end
      end
    endfunction
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
