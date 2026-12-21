package p;
  class holder;
    bit used[$];
  endclass
  class sv;
    static sv settings[$];
    function void check();
      foreach (settings[i]) begin
        bit hit;
        holder h;
        h = new;
        foreach (h.used[i]) begin
          if (h.used[i]) begin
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
