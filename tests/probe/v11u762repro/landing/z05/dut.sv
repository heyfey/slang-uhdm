package up;
  typedef logic signed [63:0] it_t;
  class res #(type T = int);
    T val;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(it_t) wide;
      res#(int) narrow;
    end
  endfunction
  class leaf;
    extern function new();
  endclass
  function leaf::new();
    begin
      res#(bit [3:0]) nib;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class a_env;
    comp c;
  endclass
endpackage
package bp;
  import up::*;
  class b_env;
    leaf l;
  endclass
endpackage
module top;
  up::comp c;
  ap::a_env a;
  bp::b_env b;
  initial begin
    c = new;
    a = new;
    b = new;
  end
endmodule
