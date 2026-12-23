package up;
  class node;
    typedef bit set_t[node];
    typedef node list_t[$];
    set_t m_succ;
    list_t m_kids;
    node m_next;
    int m_w[4];
    extern function int count();
    extern function int kids(node from);
    extern function int widths();
    function int inb();
      int n = 0;
      foreach (m_succ[s]) n++;
      return n;
    endfunction
  endclass
  function int node::count();
    int n = 0;
    foreach (m_succ[s]) begin
      if (s != null) n++;
    end
    return n;
  endfunction
  function int node::kids(node from);
    int n = 0;
    foreach (m_kids[j]) n += j;
    return n;
  endfunction
  function int node::widths();
    int n = 0;
    foreach (m_w[i]) n += m_w[i];
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import ap::*;
  import up::*;
  node root;
endpackage
module top;
  import bp::*;
  initial begin
    root = new;
    $display(root.count(), root.kids(root), root.widths(), ap::k);
  end
endmodule
