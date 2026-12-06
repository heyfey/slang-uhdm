package pk;
  localparam int W = 2 * 6;
endpackage
package q;
  import pk::*;
  function automatic bit [W-1:0] f(int n);
    bit [W-1:0] l;
    l = '0;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  assign y1 = q::f(1);
endmodule
