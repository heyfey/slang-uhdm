package up;
  class comp;
    int m;
    extern function int lookup(string name);
  endclass
  function int comp::lookup(string name);
    int i;
    i = 1;
    if (name.substr(i, (i+1)) == "..") return 0;
    return 1;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new;
    $display(o.lookup("a.b"), ap::k);
  end
endmodule
