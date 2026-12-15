`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] i, output logic y);
  typedef struct packed { logic [3:0] value; } s_t;
  function automatic logic f(s_t rq, logic [1:0] k);
    return `TG(rq, k);
  endfunction
  assign y = f(4'h5, i);
endmodule
