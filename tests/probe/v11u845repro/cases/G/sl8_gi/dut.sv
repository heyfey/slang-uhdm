module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y);
  localparam int P = 1;
  if (P == 1) begin : G
    sub u (.b({<<8{x}}));
  end
endmodule
