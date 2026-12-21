package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int, int W=4);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(it_t, 8) tmp;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
