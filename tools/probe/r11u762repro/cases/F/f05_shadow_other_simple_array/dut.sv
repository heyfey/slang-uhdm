package p;
  class sv;
    static sv settings[$];
    static function void check();
      foreach (settings[i]) begin
        bit hit;
        int other[$];
        foreach (other[i]) begin
          if (other[i] == 0) begin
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
