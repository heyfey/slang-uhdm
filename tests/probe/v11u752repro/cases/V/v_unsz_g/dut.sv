package pk;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  parameter u_t P = 8'h3C;
endpackage
module top #(parameter bit H = 1'b0)(output pk::u_t o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule
