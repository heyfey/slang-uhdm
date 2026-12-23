package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
  class comp;
    v_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != N_NONE);
  endfunction
endpackage
module top;
  import up::*;
  comp o;
  initial begin
    o = new;
    $display(o.g());
  end
endmodule
