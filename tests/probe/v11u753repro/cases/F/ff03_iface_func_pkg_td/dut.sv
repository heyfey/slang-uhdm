package p;
  typedef bit t_t[$];
endpackage
interface ifc;
  import p::*;
  function automatic int f(input t_t x); return x.size(); endfunction
endinterface
module top;
  ifc i();
endmodule
