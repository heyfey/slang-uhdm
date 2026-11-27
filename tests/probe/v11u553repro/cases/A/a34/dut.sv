// non-constant actual: no fold
module dut (input logic [1:0] a, output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  assign y = f(a);
endmodule
