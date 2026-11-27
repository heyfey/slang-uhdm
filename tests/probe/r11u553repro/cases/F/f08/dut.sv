// the return variable written by bit selects
module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    f[1] = g[0];
    f[0] = g[1];
  endfunction
  assign y = f(2'b10);
endmodule
