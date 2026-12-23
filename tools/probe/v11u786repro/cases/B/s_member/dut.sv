module m(output logic [31:0] o);
  typedef struct packed { int x; int y; } s_t;
  function automatic int f(int a);
    s_t s; s.x = 6; s.x += 2; return s.x;
  endfunction
  assign o = f(3);
endmodule
