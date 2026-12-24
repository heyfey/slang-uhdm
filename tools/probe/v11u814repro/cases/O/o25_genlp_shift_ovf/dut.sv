module blk #(parameter int SH = 5) (input logic en, output logic [11:0] y);
  if (SH > 2) begin : g
    localparam logic [11:0] L = {1'b1 << 2, 4'b1111 + 4'b0001};
    assign y = L;
  end
endmodule

module top(input logic en, output logic [11:0] y);
  blk #(.SH(9)) u0(.en(en), .y(y));
endmodule
