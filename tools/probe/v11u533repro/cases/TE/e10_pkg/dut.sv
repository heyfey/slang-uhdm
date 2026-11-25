package p;
  function automatic int vb(input int value); return (value == 1) ? 1 : $clog2(value); endfunction
  localparam PW = vb(64);
endpackage
module top();
  import p::*;
  localparam W = vb(16);
  localparam V = p::vb(1);
  localparam Z = PW;
endmodule
