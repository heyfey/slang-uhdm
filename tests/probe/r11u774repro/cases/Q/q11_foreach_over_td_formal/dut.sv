package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_out;
    protected ph m_last;
    extern function void scan(output edges_t pos);
    function void run();
      scan(m_out);
    endfunction
  endclass
  function void ph::scan(output edges_t pos);
    pos[this] = 1;
    foreach (pos[p]) begin
      m_last = p;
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
    o.run();
    $display(ap::k);
  end
endmodule
