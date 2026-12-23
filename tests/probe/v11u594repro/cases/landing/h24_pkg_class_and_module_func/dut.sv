package pk;
  class sink_c;
    function void put(int x); endfunction
  endclass
  class c;
    sink_c s;
    function void f(int a, bit gate);
      if (gate) s.put(a);
      while (a > 0) begin s.put(a); a--; end
    endfunction
  endclass
  function automatic int pf(int a, bit gate);
    if (gate) return a;
    return 0;
  endfunction
endpackage
module top;
  import pk::*;
  c o;
  function automatic int mf(int a, bit gate);
    int loc;
    if (gate) loc = a;
    return loc;
  endfunction
endmodule
