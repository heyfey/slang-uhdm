`define TG(Q, I) Q``.value[I]
`define TH(Q, I) Q.value[I]
package p;
  class q; int value[$]; endclass
  class c;
    function void f(q rq, int y);
      int x;
      for (int i = 0; i < 2; i++) begin
        if (rq.value[i] == y) return;
      end
    endfunction
  endclass
endpackage
module top; endmodule
