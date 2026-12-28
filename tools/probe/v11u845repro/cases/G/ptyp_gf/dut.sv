module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  typedef logic [7:0] arr_t [4];
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.a(arr_t'{default: 8'h5}));
  end
endmodule
