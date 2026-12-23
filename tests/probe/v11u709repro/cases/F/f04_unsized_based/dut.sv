package pk;
  function automatic int unsigned f(input int n);
    return 'd5;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter int unsigned P = pk::f(1);
  assign s = P;
endmodule
