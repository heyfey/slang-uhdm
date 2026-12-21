package p;
  class grid;
    int n[4];
    int total;
    function void sum();
      foreach (n[i]) begin
        total += n[i];
      end
      foreach (n[i]) begin
        total -= n[i];
      end
    endfunction
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
