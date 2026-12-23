package p;
  class cache #(type K = int, type V = int);
    protected V m_vals[K];
    protected int m_hits[K];
    int m_plain[string];
    extern function int count();
    extern function void clear();
  endclass
  function int cache::count();
    int n;
    foreach (m_vals[k]) n++;
    foreach (m_hits[h]) n += m_hits[h];
    foreach (m_plain[s]) n++;
    return n;
  endfunction
  function void cache::clear();
    foreach (m_hits[k]) m_hits[k] = 0;
  endfunction
endpackage
module top;
  p::cache #(string, int) c;
  initial c = new;
endmodule
