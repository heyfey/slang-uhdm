module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  assign y = {1'b1 << 2, 4'd15 + 4'd1};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
