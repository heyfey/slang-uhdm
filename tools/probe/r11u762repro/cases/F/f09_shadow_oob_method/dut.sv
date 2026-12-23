package p;
  class sv;
    int a[$];
    int b[$];
    extern function void check();
  endclass
  function void sv::check();
    foreach (a[i]) begin
      foreach (b[i]) begin
        b[i] = 0;
      end
    end
  endfunction
endpackage
module top;
  p::sv s;
  initial s = new;
endmodule
