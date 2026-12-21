package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(int) tmp;
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
