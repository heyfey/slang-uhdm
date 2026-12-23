module dut (output logic [3:0] y);
  function automatic logic [1:0] h(logic [1:0] v);
    return ~v;
  endfunction
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[1:0] = h(g[1:0]);
    d[3:2] = g[3:2];
    return d;
  endfunction
  assign y = f(4'b1001);
endmodule
