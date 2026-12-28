module sub(input logic [31:0] data [3:0]);
endmodule

module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u0(.data('{default:'0}));
  end
endmodule
