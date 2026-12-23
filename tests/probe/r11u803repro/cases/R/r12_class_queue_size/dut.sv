// § pasteRunRunningLayout803
`define TQ(Q) Q``.value
`define TG(Q, I) Q``.value[I]
package p;
  class q; int value[$]; endclass
  class c;
    function int f(q rq);
      for (int i = 0; i < `TQ(rq).size(); i++)
        if (`TG(rq, i) == 3) return i;
      return -1;
    endfunction
  endclass
endpackage
module top; endmodule
