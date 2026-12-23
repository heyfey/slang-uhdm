module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  function automatic logic [W:0] f(input logic [W:0] i);
    struct packed { d_t a; logic b; } t;
    t = i;
    return t;
  endfunction
  assign y = f(x);
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
