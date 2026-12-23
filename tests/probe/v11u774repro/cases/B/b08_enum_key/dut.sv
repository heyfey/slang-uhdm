package up;
  typedef enum { E_A, E_B } e_t;
  class ph;
    typedef int by_e_t[e_t];
    by_e_t m_by;
    int n;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_by[e]) begin
      n += int'(e);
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
