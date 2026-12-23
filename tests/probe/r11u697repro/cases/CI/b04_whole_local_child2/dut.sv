module m (input logic [1:0] p, output logic [15:0] o, output logic [1:0] o2);
  logic [15:0] mm [4];
  assign mm = '{16'd4, 16'd5, 16'd6, 16'd7};
  if (1) begin : g
    logic [15:0] mem [4];
    logic [1:0] q;
    logic [1:0] r;
    assign mem = '{16'd1, 16'd2, 16'd3, {14'b0, p}};
    assign q = p;
    always_comb r = ~p;
    assign o = mem[1] ^ 16'd0;
    assign o2 = q;
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o, output logic [1:0] o2);
  m u (.p(p), .o(o), .o2(o2));
  m u2 (.p(~p), .o(), .o2());
endmodule
