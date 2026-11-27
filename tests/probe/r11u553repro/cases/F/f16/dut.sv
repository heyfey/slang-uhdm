// the bit-written 4-bit local returned into a NARROWER left side
module dut (output logic [1:0] y);
  function automatic logic [3:0] f(logic [1:0] g);
    logic [3:0] d;
    d[3] = g[0];
    d[2] = g[1];
    d[1:0] = 2'b11;
    return d;
  endfunction
  assign y = f(2'b10);
endmodule
