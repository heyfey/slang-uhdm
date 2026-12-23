module m (input logic [1:0] p, output logic [15:0] o);
  if (1) begin : g
    if (1) begin : h
      logic [15:0] mem [4];
      logic [1:0] q;
      assign mem = '{16'd1, 16'd2, 16'd3, {14'b0, p}};
      assign q = p;
      assign o = mem[q];
    end
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o);
  m u (.p(p), .o(o));
endmodule
