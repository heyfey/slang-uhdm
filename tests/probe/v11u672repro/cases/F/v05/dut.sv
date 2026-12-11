package aa;
  function automatic logic [3:0] f;
    output logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = '1;
    a = v;
    f = v;
  endfunction
endpackage
module top;
endmodule
