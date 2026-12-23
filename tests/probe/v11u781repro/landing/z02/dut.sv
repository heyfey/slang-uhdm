package up;
  class node;
    typedef bit set_t[node];
    typedef int cnt_t[string];
    set_t edges;
    cnt_t hits;
    int vals[4];
    node kids[$];
    extern function int fin();
    extern function int tally(node other);
    extern function int plain();
  endclass
  function int node::fin();
    node succ;
    string key;
    int n = 0;
    foreach (edges[succ]) begin
      if (succ != null) n++;
    end
    foreach (hits[key]) n += hits[key];
    succ = null;
    return n;
  endfunction
  function int node::tally(node other);
    int i;
    node succ;
    int n = 0;
    foreach (vals[i]) n += vals[i];
    foreach (other.edges[succ]) n++;
    foreach (kids[k]) n += kids[k].vals[0];
    return n + i;
  endfunction
  function int node::plain();
    int n = 0;
    foreach (edges[e]) n++;
    foreach (vals[v]) n += vals[v];
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import up::*;
  node root;
endpackage
module top;
  import bp::*;
  initial begin
    root = new;
    $display(root.fin(), root.tally(root), root.plain(), ap::k);
  end
endmodule
