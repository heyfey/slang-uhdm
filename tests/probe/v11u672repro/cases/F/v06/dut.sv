package aa;
  function automatic logic [3:0] f;
    ref logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
module top;
endmodule
