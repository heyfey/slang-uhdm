// three-deep nested calls of select-built values
module dut (output logic [3:0] y);
  function automatic logic [3:0] swp(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  function automatic logic [3:0] rot(logic [3:0] g);
    logic [3:0] d;
    d[3] = g[0];
    d[2:0] = g[3:1];
    return d;
  endfunction
  function automatic logic [3:0] lo(logic [3:0] g);
    return g[3:0];
  endfunction
  assign y = lo(rot(swp(4'b0011)));
endmodule
