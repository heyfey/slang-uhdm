package p;
  class grid;
    int n[4];
    int total;
    function void sum();
      foreach (n[i]) begin
        foreach (n[j]) begin
          foreach (n[i]) begin
            total += n[i] + j;
          end
        end
      end
    endfunction
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
