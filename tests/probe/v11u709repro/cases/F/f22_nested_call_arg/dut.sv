package pk;
  function automatic int g(input int n);
    return n + 1;
  endfunction
  function automatic int f(input int n);
    if (n > 2) return 32'd40;
    return 32'd41;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter int P = pk::f(pk::g(1));
  assign s = P;
endmodule
