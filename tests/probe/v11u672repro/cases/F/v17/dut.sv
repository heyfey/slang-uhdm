package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    input logic [1:0] b;
    reg [$bits(a)+$bits(b)-1:0] v;
    v = {a, b};
    f = v[3:0];
  endfunction
endpackage
module top;
endmodule
