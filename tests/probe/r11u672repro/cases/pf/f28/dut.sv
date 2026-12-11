package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    input logic [7:0] b;
    reg [$bits(b)-1:0] v;
    f = a;
  endfunction
endpackage
