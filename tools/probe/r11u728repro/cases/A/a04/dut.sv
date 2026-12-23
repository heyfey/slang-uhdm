package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t C = '{a: 8'h12, b: 8'h34};
  function automatic s_t f(s_t c); f = c; endfunction
  localparam s_t D = f(C);
endpackage
module dut #(parameter p::s_t P = p::D) (output logic [15:0] o);
  assign o = P;
endmodule
