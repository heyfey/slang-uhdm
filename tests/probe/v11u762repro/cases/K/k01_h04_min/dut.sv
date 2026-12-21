package p;
  class root;
    typedef int unsigned size_t;
    typedef logic [3:0] nib_t;
  endclass
  class mid extends root;
  endclass
  class comp extends mid;
    extern function bit lo();
    function size_t size();
      return 0;
    endfunction
  endclass
  function bit comp::lo();
    return 1;
  endfunction
endpackage
module top;
  p::comp h;
  initial h = new;
endmodule
