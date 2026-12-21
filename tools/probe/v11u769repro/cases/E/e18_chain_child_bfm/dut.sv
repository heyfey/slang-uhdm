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
package tp;
  import up::*;
  import ap::*;
  class test;
    agent a;
  endclass
endpackage
module bfm;
  import up::*;
  import ap::*;
  logic a;
endmodule
module top;
  import up::*;
  import tp::*;
  bfm b();
  test t;
  initial t = new;
endmodule
