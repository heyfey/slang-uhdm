package pk;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;function automatic logic [7:0] f(input int x); return x + 1; endfunction
  parameter s_t P = f(1);
endpackage
module top #(parameter bit H = 1'b0)(output pk::s_t o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule
