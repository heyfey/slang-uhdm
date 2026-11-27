// v11u550 F/fa14_struct_ret
module gate(w);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t bar(integer a);
    bar = '{a: a[3:0], b: 4'h3};
  endfunction
  output s_t w = bar(2);
endmodule
