// select write with a parameter index and a module parameter actual
module dut #(parameter int K = 2, parameter logic [3:0] V = 4'b0110) (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = g;
    d[K] = ~g[K];
    return d;
  endfunction
  assign y = f(V);
endmodule
