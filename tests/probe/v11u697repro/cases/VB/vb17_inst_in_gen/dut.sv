module m (input logic [1:0] p, input logic c, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] mem [4];
    logic [1:0] q;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign q = p;
    assign o = mem[q];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o [2]);
  for (genvar k = 0; k < 2; k++) begin : gi
    m u (.p(p), .c(c), .o(o[k]));
  end
endmodule
