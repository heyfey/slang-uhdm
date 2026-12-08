package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
interface ifc import p::*; ();
  typedef logic [W-1:0] t_t;
  t_t x;
endinterface
module dut (output logic [9:0] o);
  ifc i ();
  assign i.x = '0;
  assign o = i.x;
endmodule
