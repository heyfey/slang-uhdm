interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
module m(types t, input logic [15:0] i, output logic [15:0] o);
  typedef t.s_t r_t;
  function automatic logic [15:0] g(r_t [1:0] v); return v; endfunction
  assign o = g(i);
endmodule
module top(input logic [15:0] i, output logic [15:0] o); types t(); m u(.t(t), .i(i), .o(o)); endmodule
