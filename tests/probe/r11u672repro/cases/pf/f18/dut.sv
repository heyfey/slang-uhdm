package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v1;
    logic [$bits(a)-1:0] v2;
    f = a;
  endfunction
endpackage
