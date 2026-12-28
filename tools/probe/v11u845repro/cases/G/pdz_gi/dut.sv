module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y);
  localparam int P = 1;
  if (P == 1) begin : G
    sub u (.a('{default: '0}));
  end
endmodule
