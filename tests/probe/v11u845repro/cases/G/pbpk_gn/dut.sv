module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y, input logic s);
  localparam int P = 1;
  for (genvar g = 0; g < 1; g++) begin : G
    if (P == 1) begin : H
    sub u (.b('{default: 1'b1}));
    end
  end
endmodule
