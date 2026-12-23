package tp;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
endpackage
package up;
  import tp::*;
  class comp;
    v_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != N_NONE);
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
