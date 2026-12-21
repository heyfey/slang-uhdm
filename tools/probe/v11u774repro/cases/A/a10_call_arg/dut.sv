package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  function automatic int f(int x);
    return x + 1;
  endfunction
  class comp;
    v_t detail;
    extern function int g();
  endclass
  function int comp::g();
    return f(N_LOW) + detail;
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
