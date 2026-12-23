package pk;
  function automatic int f(input int a, input int b);
    if (a + b > 3) return 32'd100;
    return 32'd200;
  endfunction
endpackage
module dut #(parameter int X = 2) (output logic [31:0] s);
  parameter int P = pk::f(X * 2, 1);
  assign s = P;
endmodule
