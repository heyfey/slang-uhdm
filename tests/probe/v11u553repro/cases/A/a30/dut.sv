// two instances with different parameter actuals
module m #(parameter logic [3:0] V = 4'h0) (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  assign y = f(V);
endmodule
module dut (output logic [3:0] a, output logic [3:0] b);
  m #(.V(4'b0001)) u1 (.y(a));
  m #(.V(4'b1100)) u2 (.y(b));
endmodule
