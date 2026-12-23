package p;
  function void f();
    begin
      typedef int q_t[$];
      q_t x;
      x[0] = 1;
      foreach (x[i]) x[i] = 0;
    end
  endfunction
endpackage
module top;
endmodule
