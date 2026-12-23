package p;
  class root;
    typedef int unsigned size_t;
  endclass
  class comp extends root;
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
