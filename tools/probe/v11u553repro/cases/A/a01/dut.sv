// local narrower than the return type: bit-written 2-bit local returned as 8 bits
module dut (output logic [7:0] y);
  function automatic logic [7:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  assign y = f(2'b10);
endmodule
