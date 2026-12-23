package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] a_vec;
    f = a;
  endfunction
endpackage
module top(input logic [3:0] i, output logic [3:0] o);
  assign o = aa::f(i);
endmodule
