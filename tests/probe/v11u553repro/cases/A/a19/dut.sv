// z and x bits written by selects
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic g);
    logic [3:0] d;
    d = 4'b0000;
    d[1] = 1'bz;
    d[2] = 1'bx;
    d[0] = g;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
