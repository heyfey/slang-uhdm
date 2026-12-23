package pk;
  localparam int W = 2 * 6;
  function automatic bit [W-1:0] f(int n);
    bit [W-1:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [W-1:0] P = f(1);
endpackage
module dut(output logic [11:0] y1);
  assign y1 = pk::P;
endmodule
