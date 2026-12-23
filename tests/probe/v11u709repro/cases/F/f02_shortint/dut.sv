package pk;
  function automatic shortint f(input int n);
    return 16'd300;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter shortint P = pk::f(1);
  assign s = P;
endmodule
