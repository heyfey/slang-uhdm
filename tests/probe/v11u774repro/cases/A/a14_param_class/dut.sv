package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp #(int W = 4);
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
  up::comp #(8) o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
