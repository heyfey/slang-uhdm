package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
interface ifc;
  import aa::*;
  logic [3:0] d, q;
  assign q = f(d);
endinterface
module top;
  ifc i();
endmodule
