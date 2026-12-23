package p;
  class grid;
    int n[4];
    int total;
    function void sum();
      for (int i = 0; i < 2; i++) begin
        foreach (n[i]) begin
          total += n[i];
        end
      end
    endfunction
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
