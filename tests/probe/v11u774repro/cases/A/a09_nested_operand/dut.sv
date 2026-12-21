package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp;
    v_t detail;
    bit on;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != N_LOW) && on;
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
