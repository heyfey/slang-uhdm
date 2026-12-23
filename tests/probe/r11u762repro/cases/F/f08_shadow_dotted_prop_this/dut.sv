package p;
  class sv;
    bit used[$];
    static sv settings[$];
    function void check();
      foreach (settings[i]) begin
        bit hit;
        foreach (this.used[i]) begin
          if (this.used[i]) begin
            hit = 1;
          end
        end
      end
    endfunction
  endclass
endpackage
module top;
  p::sv s;
  initial s = new;
endmodule
