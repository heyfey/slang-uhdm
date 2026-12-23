package pk;
  localparam int U = 32'd12; localparam int V = U; localparam int W = V;
  function automatic bit [W-1:0] f(int n);
    bit [W-1:0] l;
    l = '0;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  assign y1 = pk::f(1);
endmodule
