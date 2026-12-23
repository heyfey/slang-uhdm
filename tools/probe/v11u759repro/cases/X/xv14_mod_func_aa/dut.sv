package pk;
  class rt;
    typedef int q_t[$];
  endclass
endpackage
module top;
  function automatic int f();
    pk::rt::q_t all[string];
    return all.size();
  endfunction
  initial $display(f());
endmodule
