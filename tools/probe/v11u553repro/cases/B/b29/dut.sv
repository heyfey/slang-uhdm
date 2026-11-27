module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g, int k);
    logic [3:0] d;
    d = 4'b0000;
    d[k +: 2] = g[1:0];
    return d;
  endfunction
  assign y = f(4'b0011, 1);
endmodule
