package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } el_t;
  typedef el_t [1:0] cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{'{a: 8'h1, b: x[7:0]}, '{a: y[7:0], b: 8'h2}};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
