package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { e_t e; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{e: E2, b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
