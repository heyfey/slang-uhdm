package pk;
  function automatic integer f(input int n);
    return 32'd17;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter integer P = pk::f(1);
  assign s = P;
endmodule
