`define SEL(Q, I) Q``.value[I]
`define FLD(S, F) S``.F
`define BOTH(A, B) A``_``B
package p;
  class item;
    int value[4];
  endclass
  class holder;
    item rq;
    int total;
    function void run();
      for (int iter = 0; iter < 4; iter++) begin
        if (`SEL(rq, iter) == 3) total = total + `SEL(rq, iter);
        total = `FLD(rq, value[0]) + `SEL(rq, 1);
      end
    endfunction
  endclass
endpackage
module top(input logic [1:0] i, input logic b, output logic [2:0] y);
  struct packed { logic [3:0] value; logic [3:0] other; } rq;
  logic lo_q;
  assign rq = 8'h5a;
  assign `BOTH(lo, q) = b;
  assign y[0] = `SEL(rq, i) & `FLD(rq, other[0]);
  assign y[1] = `SEL(rq, 2'd1) | `SEL(rq, i);
  always_comb begin
    y[2] = lo_q;
    if (`SEL(rq, i)) y[2] = `FLD(rq, value[3]);
  end
endmodule
