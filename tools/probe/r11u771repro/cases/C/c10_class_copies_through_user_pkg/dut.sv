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
package ap;
  import up::*;
  class ac extends comp;
  endclass
endpackage
package dp;
  import up::*;
  import ap::*;
  class dc extends ac;
  endclass
endpackage
module top;
  import up::*;
  import dp::*;
  dc c;
  initial c = new;
endmodule
