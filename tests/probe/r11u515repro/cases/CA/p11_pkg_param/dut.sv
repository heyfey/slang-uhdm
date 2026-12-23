package pk;
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
endpackage
module dut(output logic [7:0] y);
  assign y = pk::P;
endmodule
