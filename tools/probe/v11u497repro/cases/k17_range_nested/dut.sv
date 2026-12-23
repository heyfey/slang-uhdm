module dut(output logic [7:0] y);
  function automatic int g(int x);
    int t;
    t = 2;
    return t + x;
  endfunction
  function automatic int f(int x);
    int u;
    u = 1;
    return u + x;
  endfunction
  logic [f(g(2)):0] v;
  assign y = v;
endmodule
