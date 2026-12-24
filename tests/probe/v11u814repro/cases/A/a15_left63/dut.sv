module blk #(parameter int SH = 5) (input logic en, output logic [79:0] y);
  assign y = {63'd1 << 2, 1'b0};
endmodule

module top(input logic en, output logic [79:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
