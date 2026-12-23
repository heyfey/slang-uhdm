package pk;
  typedef bit [1:0] b2_t;
  class user_c;
    b2_t a;
    b2_t b;
    covergroup cg;
      coverpoint a;
    endgroup
    function new();
      cg = new;
    endfunction
  endclass
endpackage
module top;
endmodule
