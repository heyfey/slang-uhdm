module dut (output logic [3:0] y);
  typedef logic [3:0] n_t;
  function automatic n_t f(logic [3:0] g);
    n_t d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  assign y = f(4'b0001);
endmodule
