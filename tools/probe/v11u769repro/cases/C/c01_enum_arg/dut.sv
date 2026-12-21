package up;
  typedef enum logic [1:0] {E0, E1} e_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(e_t) tmp;
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp c;
  initial c = new;
endmodule
