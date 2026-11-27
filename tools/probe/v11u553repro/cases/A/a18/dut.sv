// compound select write
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = g;
    d[1:0] |= 2'b01;
    return d;
  endfunction
  assign y = f(4'b1000);
endmodule
