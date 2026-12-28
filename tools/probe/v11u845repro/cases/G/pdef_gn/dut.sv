module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  localparam int P = 1;
  for (genvar g = 0; g < 1; g++) begin : G
    if (P == 1) begin : H
    sub u (.a('{default: 8'h3C}));
    end
  end
endmodule
