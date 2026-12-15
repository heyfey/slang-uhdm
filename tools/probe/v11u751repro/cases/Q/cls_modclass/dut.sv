package rt;
  class holder;
    typedef holder it;
  endclass
  holder::it pv;
endpackage
module top ();
  import rt::*;
  class c;
    function int f();
      return pv == null;
    endfunction
  endclass
  c o;
endmodule
