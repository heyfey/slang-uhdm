package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp;
    static v_t detail;
    extern static function bit g();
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
  initial begin
    $display(up::comp::g(), ap::k);
  end
endmodule
