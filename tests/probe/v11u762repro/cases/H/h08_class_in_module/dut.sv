module top;
  class grid;
    int n[4];
    int total;
    function void sum();
      foreach (n[i]) begin
        foreach (n[i]) begin
          total += n[i];
        end
      end
    endfunction
  endclass
  grid g;
  initial g = new;
endmodule
