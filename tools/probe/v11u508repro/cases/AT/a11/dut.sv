module top;
  localparam int a = 5;
  localparam int b = a + 1;
  function automatic int f();
    typedef enum logic [b-1:0] { e0, e1 } e_t;
    e_t v;
    v = e1;
    return int'(v);
  endfunction
  int r;
  initial r = f();
endmodule
