module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  localparam int P = 1;
  typedef logic [7:0] arr_t [4];
  if (P == 1) begin : G
    sub u (.a(arr_t'{default: 8'h5}));
  end
endmodule
