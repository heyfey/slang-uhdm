module m (input logic [1:0] p, output logic [15:0] o);
  if (1) begin : g
    logic [15:0] mem [4];
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o, output logic [15:0] o2);
  m u (.p(p), .o(o));
  m u2 (.p(~p), .o(o2));
endmodule
