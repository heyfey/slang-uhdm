module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  assign y = {1'b1 << 2, 4'b1110 + 4'b0001};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
