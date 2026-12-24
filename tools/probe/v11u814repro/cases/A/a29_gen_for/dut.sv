module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = {4'b0001 << 2, 1'b0};
  end
endmodule

module top(input logic en, output logic [11:0] y [3]);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
