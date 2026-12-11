module top #(parameter int K = 0) (input logic [7:0] a, output logic [7:0] o, output logic [7:0] p);
  if (K == 1) begin : g
    assign o = a;
  end else begin : h
    wire [7:0] hl;
    assign hl = a;
    wire [7:0] hw = hl ^ a;
    if (1) begin : n
      wire [7:0] nl;
      assign nl = hl;
      wire [7:0] nw = nl ^ hl ^ a;
      assign o = nw ^ hw;
    end
  end
  wire [7:0] tw = h.hl;
  assign p = tw;
endmodule
