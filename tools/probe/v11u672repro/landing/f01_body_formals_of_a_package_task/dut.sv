package aa;
  task automatic t;
    input logic [3:0] a;
    output logic [7:0] b;
    inout logic [1:0] c;
    reg [$bits(a)-1:0] av;
    reg [$bits(b)+$bits(c)-1:0] bv;
    av = a;
    bv = {b, c};
    b = {av, av};
  endtask
  function automatic logic [3:0] f;
    input logic [3:0] a;
    typedef logic [$bits(a)-1:0] l_t;
    l_t v;
    v = a;
    f = v;
  endfunction
endpackage
module top;
endmodule
