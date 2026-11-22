// § matchCondOp511 § condPredCompAnd511
module top();
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  logic [7:0] k;
  assign k = t matches tagged b .w &&& w > 8'd3 ? w : 8'd0;
endmodule
