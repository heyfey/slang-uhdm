package q;
  class C #(int R = 2);
    function int f();
      int unsigned p [R];
      foreach (p[i]) p[i] = i;
      return p[0];
    endfunction
  endclass
endpackage
module top (output int o);
  initial begin q::C#(3) c = new; o = c.f(); end
endmodule
