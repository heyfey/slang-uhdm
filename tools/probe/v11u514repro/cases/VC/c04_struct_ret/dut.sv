typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module top(output logic [7:0] o);
  function automatic s_t f(int x);
    s_t r;
    r.a = x[3:0];
    r.b = 4'h1;
    return r;
  endfunction
  parameter P = f(5);
  assign o = P;
endmodule
