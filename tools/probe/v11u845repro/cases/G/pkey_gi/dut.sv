module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  localparam int P = 1;
  if (P == 1) begin : G
    sub u (.a('{0: 8'h1, default: 8'h0}));
  end
endmodule
