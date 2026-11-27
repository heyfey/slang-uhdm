module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[2 +: 2] = g[1:0];
    d[1 -: 2] = g[3:2];
    return d;
  endfunction
  assign y = f(4'b0110);
endmodule
