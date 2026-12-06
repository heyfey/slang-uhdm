package cfg_pkg;
  parameter int W = 3 * 3;
endpackage
module dut (output logic [8:0] o);
  function automatic bit [cfg_pkg::W-1:0] z_f(int n);
    bit [cfg_pkg::W-1:0] r;
    r = '0;
    return r;
  endfunction
  assign o = z_f(1);
endmodule
