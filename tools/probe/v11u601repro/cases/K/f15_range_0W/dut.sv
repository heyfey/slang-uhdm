package pk;
  localparam int W = 2 * 6;
  function automatic bit [0:W-1] f(int n);
    bit [0:W-1] l;
    l = '0;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  assign y1 = pk::f(1);
endmodule
