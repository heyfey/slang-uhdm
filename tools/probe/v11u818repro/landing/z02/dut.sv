package pk;
  function automatic int scale(int x);
    return 2 * x;
  endfunction
  function automatic int bias(int x, int y);
    return x + y;
  endfunction
  class base_c;
    int k = 1;
    extern function int scale(int x);
    extern function int bias(int x, int y);
  endclass
  function int base_c::scale(int x);
    return x + k;
  endfunction
  function int base_c::bias(int x, int y);
    return scale(x) + y;
  endfunction
  class item_c extends base_c;
    int w [3];
    extern function int total(int i);
    extern function int twice(int x);
  endclass
  function int item_c::total(int i);
    int s = i;
    foreach (w[i]) s += scale(w[i]);
    return s;
  endfunction
  function int item_c::twice(int x);
    return bias(x, x) + scale(x);
  endfunction
endpackage
module y02 (output int o);
  import pk::*;
  item_c h;
  initial begin
    h = new;
    o = h.total(2) + h.twice(3);
  end
endmodule
