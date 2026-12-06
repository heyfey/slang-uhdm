package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  if (p::f(5, 32) == 64'h0000000500000020) begin : g
    assign o = 1;
  end else begin : h
    assign o = 2;
  end
endmodule
