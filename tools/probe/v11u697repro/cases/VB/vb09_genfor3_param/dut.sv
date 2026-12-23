module m #(parameter int W = 8) (input logic [1:0] p, input logic c, output logic [W-1:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [W-1:0] mem [4];
    logic [1:0] q;
    assign mem = '{W'(i), W'(1), W'(2), W'(3)};
    assign q = p ^ 2'(i);
    assign o[i] = mem[q];
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [7:0] o [3], output logic [3:0] o2 [3]);
  m u0 (.p(p), .c(c), .o(o));
  m #(.W(4)) u1 (.p(~p), .c(c), .o(o2));
endmodule
