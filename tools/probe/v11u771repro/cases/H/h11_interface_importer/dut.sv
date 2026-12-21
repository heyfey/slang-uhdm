package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(it_t) tmp;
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
interface bus;
  import cp::*;
  logic v;
endinterface
module top;
  bus b();
endmodule
