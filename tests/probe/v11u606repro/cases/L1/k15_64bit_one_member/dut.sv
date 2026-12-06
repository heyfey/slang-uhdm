package p;
  typedef struct packed { logic [63:0] a; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: {x, y}};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
