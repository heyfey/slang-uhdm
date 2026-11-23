package pk;
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
endpackage
module dut(output logic [7:0] y);
  localparam P = pk::f(3);
  assign y = P;
endmodule
