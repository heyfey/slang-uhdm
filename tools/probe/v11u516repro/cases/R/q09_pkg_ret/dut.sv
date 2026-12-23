package pk;
  function automatic logic [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
endpackage
module dut(output logic [7:0] y);
  assign y = pk::f(8'h1);
endmodule
