// interface-free module with a function returning a bit-select-built local into a narrower lhs, 1-bit lhs
module dut (output logic y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3] = g[0]; d[2] = g[1]; d[1] = g[2]; d[0] = g[3];
    return d;
  endfunction
  assign y = f(4'b1110);
endmodule
