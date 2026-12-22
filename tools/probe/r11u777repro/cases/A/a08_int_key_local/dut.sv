package up;
  class ph;
    int m_q[int];
    extern function int walk();
  endclass
  function int ph::walk();
    int visited[int];
    int n = 0;
    foreach (m_q[i]) begin
      if (!visited.exists(i)) n++;
    end
    return n;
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
    $display(o.walk(), ap::k);
  end
endmodule
