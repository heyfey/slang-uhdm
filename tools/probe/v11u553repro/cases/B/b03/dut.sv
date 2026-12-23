module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    logic [1:0] r;
    d[1] = g[0];
    d[0] = g[1];
    if (d[1]) r = 2'b11;
    else r = 2'b00;
    return r;
  endfunction
  assign y = f(2'b01);
endmodule
