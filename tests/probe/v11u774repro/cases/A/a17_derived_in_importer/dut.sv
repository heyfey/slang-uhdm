package up;
  typedef enum { N_NONE = 0, N_LOW = 100 } v_t;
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
  class dcomp extends comp;
    extern function bit h();
  endclass
  function bit dcomp::h();
    return (detail == N_NONE);
  endfunction
endpackage
module top;
  ap::dcomp o;
  initial begin
    o = new;
    $display(o.g(), o.h());
  end
endmodule
