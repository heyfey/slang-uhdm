package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam int C = 5;
  function automatic s_t f(int c); f = c; endfunction
  localparam s_t D = f(C);
endpackage
module dut(output logic [15:0] o);
  assign o = p::D;
endmodule
