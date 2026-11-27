// module functions, nested call with a constant actual (f10 without the package)
module dut (output logic [1:0] z);
  function automatic logic [1:0] outer(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1] ^ g[0];
    return d;
  endfunction
  function automatic logic [1:0] inner(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  assign z = outer(inner(2'b10));
endmodule
