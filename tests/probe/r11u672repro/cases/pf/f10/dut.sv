package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    logic [3:0] l;
    reg [$bits(l)-1:0] a_vec;
    f = a;
  endfunction
endpackage
