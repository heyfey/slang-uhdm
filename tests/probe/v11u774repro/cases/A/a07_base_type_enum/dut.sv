package up;
  typedef enum logic [3:0] { N_NONE = 4'h3, N_LOW = 4'hc } v_t;
  class comp;
    v_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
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
