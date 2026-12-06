package pk;
  localparam int W = 2 * 6;
endpackage
module dut import pk::*; #(parameter int K = 1 + 0) (output logic [11:0] y1);
  function automatic bit [W-1:0][K-1:0] f(int n);
    bit [W-1:0][K-1:0] l;
    l = '0;
    return l;
  endfunction
  assign y1 = f(1);
endmodule
