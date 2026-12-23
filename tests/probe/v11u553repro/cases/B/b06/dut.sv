module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = 2'b10;
    f = d;
  endfunction
  assign y = f(4'b0001);
endmodule
