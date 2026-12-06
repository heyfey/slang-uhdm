package p;
  typedef struct packed { logic a; logic b; logic c; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x[0], b: 1'b0, c: y[5]};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
