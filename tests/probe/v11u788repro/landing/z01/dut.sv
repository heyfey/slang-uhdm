package up;
  class K;
    int v;
    string nm;
    function int m(string t);
      return t.len() + nm.len();
    endfunction
    extern function int e(string u, K o);
  endclass
  function int K::e(string u, K o);
    return u.len() + o.v + o.nm.len();
  endfunction
  function automatic int h(string s, K k);
    int n;
    n = s.len();
    if (k.nm.len() > n) n = k.v;
    return n;
  endfunction
  task automatic tk(input string s, output int o);
    o = s.len();
  endtask
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
interface ifc;
  import a::*;
  import b::*;
endinterface
module top;
  import up::*;
  import b::*;
  ifc u();
endmodule
