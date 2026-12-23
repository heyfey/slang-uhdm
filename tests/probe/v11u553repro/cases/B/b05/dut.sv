module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    logic [3:0] r;
    d = g;
    d[3] = 1'b1;
    r = 0;
    for (int i = 0; i < 4; i++) r = r + d[i];
    return r;
  endfunction
  assign y = f(4'b0011);
endmodule
