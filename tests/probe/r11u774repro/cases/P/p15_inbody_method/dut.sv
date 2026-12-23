package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp;
    v_t detail;
    function bit g();
      return (detail != N_NONE);
    endfunction
  endclass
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
