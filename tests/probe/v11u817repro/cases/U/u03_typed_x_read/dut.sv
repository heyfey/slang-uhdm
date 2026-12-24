package p;
  typedef bit [27:0] f_t;
  parameter f_t A = (1<<4);
endpackage
import p::A;
class C;
  function bit g(bit [27:0] x); return x == A; endfunction
endclass
module top; C c; endmodule
