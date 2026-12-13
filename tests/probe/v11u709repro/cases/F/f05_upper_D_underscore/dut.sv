package pk;
  function automatic int f(input int n);
    return 32'D1_0;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter int P = pk::f(1);
  assign s = P;
endmodule
