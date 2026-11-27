module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d[3:2] + 1'b1;
  endfunction
  assign y = f(4'b0001);
endmodule
