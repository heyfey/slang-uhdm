module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  class c;
    logic [15:0] r;
    function void set(a_t [1:0] v); r = v; endfunction
  endclass
  c x;
  initial begin x = new; x.set(16'h1234); end
endmodule
