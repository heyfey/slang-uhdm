package aa;
  function automatic int f;
    input logic [7:2] a;
    input logic [3:0] b;
    reg [$size(a)-1:0] v0;
    reg [$left(a):$right(a)] v1;
    reg [$high(b):0] v2;
    int n = $bits(a);
    v0 = a;
    v1 = a;
    v2 = b;
    f = n + v0 + v1 + v2;
  endfunction
endpackage
module top;
endmodule
