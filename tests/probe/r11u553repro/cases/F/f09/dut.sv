// control: bit writes then a whole write
module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d = 2'b01;
    return d;
  endfunction
  assign y = f(2'b10);
endmodule
