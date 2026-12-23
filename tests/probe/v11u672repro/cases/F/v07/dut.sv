package aa;
  function automatic logic [31:0] f;
    input int a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
module top;
endmodule
