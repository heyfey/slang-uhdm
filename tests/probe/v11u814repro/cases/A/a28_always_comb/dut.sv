module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  always_comb y = {4'b0001 << 2, 1'b0};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
