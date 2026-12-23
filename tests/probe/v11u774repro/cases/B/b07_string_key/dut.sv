package up;
  class ph;
    typedef int names_t[string];
    names_t m_names;
    int n;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_names[s]) begin
      n += s.len();
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    o.add(o);
    $display(ap::k);
  end
endmodule
