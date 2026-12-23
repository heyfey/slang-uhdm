package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp;
    v_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
    int N_LOW;
    N_LOW = 7;
    return (detail != N_LOW);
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
