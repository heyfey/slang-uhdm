module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;
  s_t s;
  assign s = a;
  child u(.i(inc({s.h, s.l})), .o(y));
endmodule
