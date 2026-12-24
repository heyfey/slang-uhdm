module blk #(parameter int SH = 5, parameter logic [3:0] TQ = 4'b0011) (input logic en, output logic [11:0] y);
  assign y = {TQ << 1, 1'b0};
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9), .TQ(4'b0101)) u0(.en(en), .y(y));
endmodule
