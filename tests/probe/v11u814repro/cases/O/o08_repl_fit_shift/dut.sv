module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  assign y = {{2{2'b01 + 2'b01}}, 1'b1 << 1};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
