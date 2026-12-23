package pk;
  function automatic longint f(input int n);
    return 64'd5000000000;
  endfunction
endpackage
module dut (output logic [63:0] s);
  parameter longint P = pk::f(1);
  assign s = P;
endmodule
