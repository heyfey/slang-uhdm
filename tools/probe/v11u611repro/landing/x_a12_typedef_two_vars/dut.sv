module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v, w;
  assign v = x;
  assign w = v;
  assign y = w;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
