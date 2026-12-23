package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  parameter int PZ = 5;
  class comp;
    int detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != PZ);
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
