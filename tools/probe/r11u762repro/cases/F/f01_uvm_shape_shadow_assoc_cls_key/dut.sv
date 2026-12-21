package p;
  class comp;
  endclass
  class sbase;
    bit used[comp];
  endclass
  class sv extends sbase;
    static sv settings[$];
    static function void check();
      foreach (settings[i]) begin
        if (settings[i].used.size() == 0) begin
        end
        else begin
          bit hit;
          sv setting;
          setting = settings[i];
          foreach (setting.used[i]) begin
            if (setting.used[i]) begin
              hit = 1;
              break;
            end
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
