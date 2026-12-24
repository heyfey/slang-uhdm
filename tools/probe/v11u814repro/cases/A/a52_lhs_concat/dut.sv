module blk #(parameter int SH = 5) (input logic en, output logic [5:0] y, output logic [5:0] z);
  assign {y, z} = {4'b0001 << 2, 1'b0};
endmodule

module top(input logic en, output logic [5:0] y, output logic [5:0] z);
  blk #(.SH(9)) u0(.en(en), .y(y), .z(z));
endmodule
