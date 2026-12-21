package up;
  typedef enum { N_NONE = 0, N_LOW = 100, N_HIGH = 200 } v_t;
  class comp;
    v_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return detail inside {N_LOW, N_HIGH};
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
