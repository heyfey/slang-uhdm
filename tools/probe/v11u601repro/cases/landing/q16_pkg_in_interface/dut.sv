package cfg_pkg;
  localparam int W = 5 + 5;
endpackage
interface bus_if;
  import cfg_pkg::*;
  function automatic bit [W-1:0] z_f(int n);
    bit [W-1:0] r;
    r = '0;
    return r;
  endfunction
  logic [W-1:0] d;
  assign d = z_f(1);
endinterface
module dut (output logic [9:0] o);
  bus_if b ();
  assign o = b.d;
endmodule
