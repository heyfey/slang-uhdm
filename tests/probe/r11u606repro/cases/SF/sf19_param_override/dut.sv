package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module leaf #(parameter int unsigned W = 4) (output logic [31:0] o);
  localparam p::cfg_t C = p::f(W, 32);
  assign o = 0;
endmodule
module dut(output logic [31:0] o);
  leaf #(.W(7)) u(.o(o));
endmodule
