package pk;
  class rt;
    typedef int q_t[$];
  endclass
  function automatic int f();
    rt::q_t all[int];
    return all.size();
  endfunction
endpackage
module top;
  initial $display(pk::f());
endmodule
