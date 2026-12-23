package p;
  class base;
    typedef bit set_t[base];
    typedef base arr_t[];
    set_t m_succ;
    arr_t kids;
    int v;
  endclass
  class derived extends base;
    extern function int deep();
    extern function void mark();
    extern function int kidsum();
  endclass
  function int derived::deep();
    set_t s;
    int n;
    n = 0;
    s = m_succ;
    foreach (s[a]) begin
      foreach (a.m_succ[b]) n++;
    end
    return n;
  endfunction
  function void derived::mark();
    set_t s;
    foreach (m_succ[a]) s[a] = 1'b1;
    foreach (s[a]) m_succ[a] = 1'b0;
  endfunction
  function int derived::kidsum();
    arr_t k;
    int n;
    n = 0;
    k = kids;
    foreach (k[i]) n += k[i].v;
    foreach (k[i]) foreach (k[i].kids[j]) n += j;
    return n;
  endfunction
endpackage
module top;
  import p::*;
  derived d;
  initial begin
    d = new;
    d.mark();
    $display("%0d %0d", d.deep(), d.kidsum());
  end
endmodule
