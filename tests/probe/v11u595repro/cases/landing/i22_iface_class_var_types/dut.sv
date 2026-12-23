package p;
  interface class A; pure virtual function int get(); endclass
endpackage
module top;
  import p::*;
  A h;
  A q[$];
  A arr[2];
  function automatic A pick(A x); return x; endfunction
endmodule
