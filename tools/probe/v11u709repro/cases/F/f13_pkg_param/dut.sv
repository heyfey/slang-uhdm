package pk;
  function automatic int f(input int n);
    return 32'd15;
  endfunction
  parameter int P = f(1);
endpackage
module dut (output logic [31:0] s);
  assign s = pk::P;
endmodule
