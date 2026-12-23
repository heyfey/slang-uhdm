package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
module top #(parameter N = 2) (output p::S [1:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    function automatic void f2(output p::S [1:0] y);
      y = '0;
    endfunction
    p::S [1:0] w;
    always_comb f2(w);
  end
  assign o = g[0].w;
endmodule
