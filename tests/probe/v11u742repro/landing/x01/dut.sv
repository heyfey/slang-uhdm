package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, input logic en, output t_t b);
  t_t r;
  function automatic t_t inv(input t_t x);
    return ~x;
  endfunction
  assign r = en ? inv(a) : a;
  assign b = r;
endmodule
module dut import p::*; (input t_t a, input logic en, output t_t b, output t_t c, output t_t d);
  leaf u0 (.a(a), .en(en), .b(b));
  leaf u1 (.a(b), .en(en), .b(c));
  for (genvar i = 0; i < 2; i++) begin : g
    t_t w;
    leaf u (.a(a), .en(en), .b(w));
  end
  assign d = g[0].w ^ g[1].w;
endmodule
