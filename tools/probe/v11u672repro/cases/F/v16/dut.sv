package aa;
  parameter int a = 6;
  function automatic logic [3:0] f;
    input logic [3:0] b;
    reg [$bits(a)-1:0] v;
    v = b;
    f = v;
  endfunction
endpackage
module top;
endmodule
