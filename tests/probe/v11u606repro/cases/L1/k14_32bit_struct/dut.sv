package p;
  typedef struct packed { logic [15:0] a; logic [15:0] b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x[15:0], b: y[15:0]};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
