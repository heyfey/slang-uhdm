package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  function automatic logic [9:0] f(input logic [9:0] v);
    typedef logic [W-1:0] t_t;
    t_t y;
    y = v;
    return y;
  endfunction
  assign o = f(a);
endmodule
