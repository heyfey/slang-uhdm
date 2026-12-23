module top;
  typedef struct packed { logic [3:0] p, q; } s2;
  s2 t; logic [3:0] y;
  always_comb
    case (t) matches
      '{4'd1, .w}: y = w;
      '{.v, .*}: y = v;
    endcase
endmodule
