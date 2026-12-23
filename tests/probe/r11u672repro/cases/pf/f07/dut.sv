package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] a_vec;
    f = a;
  endfunction
endpackage
