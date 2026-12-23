package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;
  function automatic cfg_t f(logic [3:0] x, logic [3:0] y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [3:0] o);
  localparam p::cfg_t C = p::f(5, 3);
  assign o = 0;
endmodule
