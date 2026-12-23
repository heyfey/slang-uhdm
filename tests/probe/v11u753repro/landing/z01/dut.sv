package pk;
  class item;
    int v;
  endclass
  typedef int unsigned u_t;
  function automatic int f(string key);
    int   a [string][$];
    item  b [$][string];
    int   c [2][$];
    u_t   d [$][];
    int   e [string][int];
    int   g [$];
    int   h [3][2];
    a[key].push_back(1);
    return a[key].size() + c[0].size() + g.size() + h[0][0];
  endfunction
  task automatic t(input int n);
    string s [int][$];
    bit [3:0] m [$][$][$];
    s[n].push_back("x");
  endtask
  class holder;
    function int get(string key);
      int cache [string][$];
      static item seen [string][$];
      return cache[key].size() + seen[key].size();
    endfunction
    extern function int oob(int k);
  endclass
  function int holder::oob(int k);
    int tab [int][$];
    return tab[k].size();
  endfunction
endpackage
module top ();
  import pk::*;
  holder h;
  function automatic int mf(int k);
    int loc [$][2];
    return loc.size() + k;
  endfunction
endmodule
