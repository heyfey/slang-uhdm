// bit-written local returned, call value used by a localparam (param_assign)
module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  localparam logic [1:0] P = f(2'b10);
  assign y = P;
endmodule
