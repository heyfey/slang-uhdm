module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  wire [11:0] w = {4'b0001 << 2, 1'b0};
  assign y = w;
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
