package pk;
  function automatic int f(input int n);
    return 32'd6;
  endfunction
endpackage
module dut (output logic [7:0] s);
  parameter logic [7:0] P = pk::f(1);
  assign s = P;
endmodule
