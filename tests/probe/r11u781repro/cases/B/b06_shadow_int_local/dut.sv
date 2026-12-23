package up;
  class hop;
    int vals[$];
    extern function int fin();
  endclass
  function int hop::fin();
    int s;
    s = 0;
    begin
      int i;
      foreach (vals[i]) begin
        s += vals[i];
      end
    end
    return s;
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
    $display(h.fin(), ap::k);
  end
endmodule
