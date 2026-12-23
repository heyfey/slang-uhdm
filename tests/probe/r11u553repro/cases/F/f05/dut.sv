// whole copy of a bit-written local returned
module dut (output logic [1:0] y);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d, e;
    d[1] = g[0];
    d[0] = 1'b1;
    e = d;
    return e;
  endfunction
  assign y = f(2'b11);
endmodule
