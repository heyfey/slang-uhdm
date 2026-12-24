module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  assign y = {4'b0001 << SH, 1'b0};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
  blk #(.SH(2)) u1(.en(en), .y());
endmodule
