package up;
  typedef logic [15:0] word_t;
  class res #(type T = int);
    T item;
  endclass
  class comp;
    extern function new();
    extern function void run();
  endclass
  function comp::new();
    begin
      res#(word_t) a;
      res#(byte) b;
    end
  endfunction
  function void comp::run();
    res#(word_t) c;
  endfunction
endpackage
package bp;
  import up::*;
  class bc extends comp;
  endclass
endpackage
package cp;
  import bp::*;
  import up::*;
  class cc extends bc;
  endclass
endpackage
package dp;
  import up::*;
  import bp::*;
  import cp::*;
  class dc extends cc;
  endclass
endpackage
interface bus;
  import bp::*;
  import up::*;
  bc h;
endinterface
module leaf;
  import up::*;
  comp k;
  initial k = new;
endmodule
module top;
  import dp::*;
  dc c;
  bus b();
  leaf u();
  initial begin
    c = new;
    c.run();
  end
endmodule
