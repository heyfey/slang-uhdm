module top(output logic [5:0] o);
  typedef struct packed { logic a; logic [1:0] b; } S;
  function automatic void f2(output S [1:0] y);
    y = '0;
  endfunction
  S [1:0] w;
  always_comb f2(w);
  assign o = w;
endmodule
