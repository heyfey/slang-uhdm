package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class agent;
    comp c;
  endclass
endpackage
package bp;
  import up::*;
  class test;
    comp c;
  endclass
endpackage
module top;
  import up::*;
  import ap::*;
  import bp::*;
  agent a;
  test t;
  initial a = new;
endmodule
