package up;
  class hop;
    typedef bit edges_t[hop];
    edges_t edges;
    hop nxt;
    extern function int count();
    extern function int deep(hop start);
  endclass
  function int hop::count();
    hop succ;
    int n = 0;
    foreach (edges[succ]) begin
      if (succ != null) n++;
    end
    succ = nxt;
    return n;
  endfunction
  function int hop::deep(hop start);
    edges_t seen;
    hop succ;
    int n = 0;
    foreach (start.edges[succ]) begin
      if (!seen.exists(succ)) begin
        seen[succ] = 1;
        n += succ.count();
      end
    end
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop h;
  initial begin
    h = new;
    $display(h.deep(h), ap::k);
  end
endmodule
