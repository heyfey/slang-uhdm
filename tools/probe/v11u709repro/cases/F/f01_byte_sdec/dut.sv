package pk;
  function automatic byte f(input int n);
    if (n == 0) return 8'd12;
    return 8'sd100;
  endfunction
endpackage
module dut (output logic [31:0] s);
  localparam byte P = pk::f(1);
  localparam byte Q = pk::f(0);
  assign s = P + Q;
endmodule
