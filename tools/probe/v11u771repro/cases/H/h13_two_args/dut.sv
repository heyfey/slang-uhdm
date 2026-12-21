package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(it_t, shortint) tmp;
    end
  endfunction
endpackage
package bp;
  import up::*;
  int j;
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
module top;
endmodule
