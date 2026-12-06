package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic logic [63:0] f(int unsigned x, int unsigned y);
    f = {x, y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam logic [63:0] C = p::f(5, 32);
  assign o = 0;
endmodule
