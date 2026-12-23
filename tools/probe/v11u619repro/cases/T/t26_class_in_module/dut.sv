package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (output int o);
  class c;
    typedef logic [W-1:0] t_t;
    t_t v;
  endclass
  assign o = 1;
endmodule
