module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  always_comb begin
    struct packed { d_t a; logic b; } t;
    t = x;
    y = t;
  end
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
