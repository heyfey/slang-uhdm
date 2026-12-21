package q;
  typedef enum { QNONE = 0, QLOW = 100 } qverb_t;
endpackage
package p;
  class comp;
    q::qverb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != q::QLOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
