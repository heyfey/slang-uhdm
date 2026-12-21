package p;
  class grid;
    static int n[4];
    static int total;
    static function void sum();
      foreach (n[i]) begin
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
