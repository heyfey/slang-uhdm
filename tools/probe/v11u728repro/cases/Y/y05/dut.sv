package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; int unsigned n; } s_t;
  localparam s_t C = '{a: 8'h5A, b: 4'h3, n: 4};
  function automatic s_t f(s_t c);
    f = c;
    f.b = c.b | 4'h8;
  endfunction
  localparam s_t D = f(C);
  localparam s_t D2 = f(C);
endpackage
module dut (output logic [3:0] o);
  assign o = p::D.b ^ p::D2.b;
endmodule
