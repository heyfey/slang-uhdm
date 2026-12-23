package up;
  class res #(type T = int);
    T val;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(int) narrow;
    end
  endfunction
endpackage
package ap;
  import up::comp;
  class a_env;
    comp c;
  endclass
endpackage
module top;
  ap::a_env a;
  initial a = new;
endmodule
