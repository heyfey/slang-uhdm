// ascending local, bit writes
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [0:3] d;
    d[0] = g[0];
    d[1] = g[1];
    d[2] = g[2];
    d[3] = g[3];
    return d;
  endfunction
  assign y = f(4'b1101);
endmodule
