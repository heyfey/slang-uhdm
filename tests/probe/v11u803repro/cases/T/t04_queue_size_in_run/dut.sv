`define QS(Q) Q``.q.size()
class box;
  int q[$];
  function int n(box o); return `QS(o) + `QS(this); endfunction
endclass
module top; endmodule
