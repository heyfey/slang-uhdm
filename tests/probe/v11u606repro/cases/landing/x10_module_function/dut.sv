module dut(output logic [31:0] o);
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x);
    f = '{a: x, b: 4};
  endfunction
  localparam cfg_t C = f(5);
  assign o = 0;
endmodule
