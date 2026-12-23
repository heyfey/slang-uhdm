module m (input logic [1:0] p, output logic [15:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [15:0] mem [4];
    logic [1:0] q;
    assign mem = '{16'd1, 16'd2, 16'd3, {14'b0, p}};
    assign q = p;
    assign o[i] = mem[q];
  end
endmodule
module top (input logic [1:0] p, output logic [15:0] o [3]);
  m u (.p(p), .o(o));
endmodule
