package up;
  enum { M_NONE = 0, M_LOW = 100 } pv;
  class comp;
    int detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != M_NONE);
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
    $display(o.g(), ap::k);
  end
endmodule
