package pk;
  class rt;
    typedef int q_t[$];
  endclass
  class c;
    function int f();
      rt::q_t all[string];
      return all.size();
    endfunction
  endclass

endpackage
module top;
  pk::c h; initial h = new;
endmodule
