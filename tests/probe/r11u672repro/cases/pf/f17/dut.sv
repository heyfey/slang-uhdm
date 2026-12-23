package aa;
  parameter int W = 4;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [W-1:0] a_vec;
    f = a;
  endfunction
endpackage
