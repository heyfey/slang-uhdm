module m (input logic [1:0] p, output logic [15:0] o);
  if (1) begin : g
    logic [3:0][15:0] mem;
    logic [1:0] q;
    always_ff @(posedge p[0]) begin
      mem[q] <= 16'd1;
      q <= q + 2'd1;
    end
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o, output logic [15:0] o2, output logic [15:0] o3);
  m u (.p(p), .o(o));
  m u2 (.p(~p), .o(o2));
  m u3 (.p(p ^ 2'b01), .o(o3));
endmodule
