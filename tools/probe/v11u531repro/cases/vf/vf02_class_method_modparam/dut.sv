module top #(parameter int unsigned R = 2) (output int o);
  class C;
    function int f();
      int unsigned p [R];
      foreach (p[i]) p[i] = i;
      return p[0] + p[1];
    endfunction
  endclass
  initial begin C c = new; o = c.f(); end
endmodule
