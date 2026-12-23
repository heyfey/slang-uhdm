package p;
  class grid;
    int n[4];
    int total;
    function void sum();
      foreach (n[i]) begin
        foreach (n[i]) begin
          total += n[i];
        end
        total += i;
      end
    endfunction
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
