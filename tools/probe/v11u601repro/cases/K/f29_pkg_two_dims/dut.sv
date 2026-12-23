package pk;
  localparam int W = 2 * 3;
  localparam int H = 2;
  function automatic bit [H-1:0][W-1:0] f(int n);
    bit [H-1:0][W-1:0] l;
    l = '1;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  assign y1 = pk::f(1);
endmodule
