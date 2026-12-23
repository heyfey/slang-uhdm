package aa;
  typedef struct packed { logic [2:0] x; logic y; } s_t;
  function automatic logic [3:0] f;
    input s_t a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
module top;
endmodule
