// the call in an always_comb (not a cont_assign) and in a cont_assign
module dut (output logic [1:0] y, output logic [1:0] z);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  always_comb z = f(2'b10);
  assign y = f(2'b01);
endmodule
