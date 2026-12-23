package p;
  class sv;
    int m[3][4];
    function void check();
      foreach (m[i]) begin
        foreach (m[i][j]) begin
          m[i][j] = 0;
        end
      end
    endfunction
  endclass
endpackage
module top;
  p::sv s;
  initial s = new;
endmodule
