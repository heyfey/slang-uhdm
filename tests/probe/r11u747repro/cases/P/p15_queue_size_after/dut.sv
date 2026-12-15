`define TQ(Q) Q``.value
package p;
  class q; int value[$]; endclass
  class c;
    function int f(q rq);
      return `TQ(rq).size() + 1;
    endfunction
  endclass
endpackage
module top; endmodule
