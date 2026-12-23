package pk;
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r = '1;
    r = r & m;
    return r;
  endfunction
endpackage
module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = pk::f(8'h5);
endmodule
