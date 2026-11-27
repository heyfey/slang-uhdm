// control: an operation over the bit-written local
module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d ^ 2'b01;
  endfunction
  assign y = f(2'b10);
endmodule
