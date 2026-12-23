class C;
  typedef union tagged { int i; bit [7:0] b; } u_t;
  u_t m;
  function int get(); return m matches tagged i .k ? k : 0; endfunction
endclass
module top;
  C c;
  initial c = new;
endmodule
