interface bi; logic v; endinterface
module a #(parameter N = 2) (bi p);
  logic [N-1:0] q;
  for (genvar i = 0; i < N; i++) begin : g
    logic r;
  end
endmodule
module top; endmodule
