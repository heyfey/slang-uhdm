package cfg_pkg;
  localparam int W = 4 << 1;
  function automatic bit [W-1:0] z_f(int n);
    bit [W-1:0] r;
    r = '0;
    return r;
  endfunction
endpackage
module dut (output logic [7:0] o);
  assign o = cfg_pkg::z_f(1);
endmodule
