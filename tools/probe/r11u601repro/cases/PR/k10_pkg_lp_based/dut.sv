package pk;
  localparam int W = 32'd12;
  function automatic bit [W-1:0] f(int n);
    bit [W-1:0] l;
    l = '0;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  localparam bit [11:0] P = pk::f(1);
  assign y1 = P;
endmodule
