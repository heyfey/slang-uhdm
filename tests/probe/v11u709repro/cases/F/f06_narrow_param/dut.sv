package pk;
  function automatic int f(input int n);
    return 32'd20;
  endfunction
endpackage
module dut (output logic [3:0] s);
  parameter bit [3:0] P = pk::f(1);
  assign s = P;
endmodule
