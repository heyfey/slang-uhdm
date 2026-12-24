module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  localparam logic [3:0] QX = 4'b1x01;
  assign y = {QX << 1, 1'b0};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
