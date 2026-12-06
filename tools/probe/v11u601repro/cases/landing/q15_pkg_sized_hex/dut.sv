package cfg_pkg;
  localparam int W = 8'h0c;
endpackage
module dut import cfg_pkg::*; (output logic [11:0] o);
  function automatic bit [W-1:0] z_f(int n);
    bit [W-1:0] r;
    r = '0;
    return r;
  endfunction
  assign o = z_f(1);
endmodule
