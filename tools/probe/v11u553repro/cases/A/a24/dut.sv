// early return in a branch
module dut (output logic [3:0] y, output logic [3:0] z);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = 4'h0;
    d[2:1] = g[1:0];
    if (g[3]) return g;
    return d;
  endfunction
  assign y = f(4'b1011);
  assign z = f(4'b0011);
endmodule
