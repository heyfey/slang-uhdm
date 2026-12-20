package p;
  class b;
    extern function int f(string name);
  endclass
  function int b::f(string name);
    static int cache[string][$];
    return 0;
  endfunction
endpackage
module top; endmodule
