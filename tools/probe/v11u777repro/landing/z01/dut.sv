package up;
  class ph;
    typedef bit set_t[ph];
    typedef ph list_t[$];
    protected set_t m_succ;
    list_t m_kids;
    string m_name;
    extern function int walk(ph from, string path);
    extern function int scan(ref set_t seen);
    extern function void link(ph other);
    function int inb(ph x);
      set_t v;
      return v.exists(x);
    endfunction
  endclass
  function int ph::walk(ph from, string path);
    set_t visited;
    list_t todo;
    ph node;
    ph key;
    int n = 0;
    node = from;
    foreach (m_succ[succ]) begin
      if (!visited.exists(succ)) begin
        visited[succ] = 1;
        todo.push_back(succ);
      end
    end
    if (visited.first(key)) begin
      do n++; while (visited.next(key));
    end
    for (int i = 0; i < path.len(); i++) begin
      if (path.substr(i, i) == "/") n += todo.size();
    end
    visited.delete(from);
    return n + visited.num();
  endfunction
  function int ph::scan(ref set_t seen);
    int n = 0;
    foreach (m_kids[i]) begin
      if (seen.exists(m_kids[i])) n++;
    end
    return n;
  endfunction
  function void ph::link(ph other);
    m_succ[other] = 1;
    m_kids.push_back(other);
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import ap::*;
  import up::*;
  ph root;
endpackage
module top;
  import bp::*;
  initial begin
    root = new;
    root.link(root);
    $display(root.walk(root, "a/b"), ap::k);
  end
endmodule
