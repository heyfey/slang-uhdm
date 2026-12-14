package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t C = 16'h1234;
  function automatic s_t f(s_t c); f = c; endfunction
  localparam s_t D = f(C);
endpackage
module dut(output logic [15:0] o);
  assign o = p::D;
endmodule
