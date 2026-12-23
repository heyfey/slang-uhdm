package q1;
  typedef enum { M_A = 5, M_B = 6 } m_t;
endpackage
package q2;
  typedef enum { M_B = 9, M_C = 10 } n_t;
endpackage
package up;
  import q1::*;
  class comp;
    m_t detail;
    extern function bit g();
  endclass
  function bit comp::g();
    return (detail != M_B);
  endfunction
endpackage
package ap;
  import up::*;
  import q2::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
