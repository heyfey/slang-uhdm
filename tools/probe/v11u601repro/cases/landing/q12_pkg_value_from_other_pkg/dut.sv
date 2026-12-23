package base_pkg;
  localparam int BASE = 6;
endpackage
package cfg_pkg;
  localparam int W = base_pkg::BASE + 2;
endpackage
module dut import cfg_pkg::*; (output logic [7:0] o);
  function automatic bit [W-1:0] z_f(int n);
    bit [W-1:0] r;
    r = '1;
    return r;
  endfunction
  assign o = z_f(1);
endmodule
