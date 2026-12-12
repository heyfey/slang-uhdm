module m (input logic [1:0] p, input logic c, output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] mem [4];
    localparam int L = i + 1;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign o[i] = mem[L];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o [2]);
  m u (.p(p), .c(c), .o(o));
endmodule
