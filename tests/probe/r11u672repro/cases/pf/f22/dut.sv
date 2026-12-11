package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    input logic [$bits(a)-1:0] b;
    f = a ^ b;
  endfunction
endpackage
