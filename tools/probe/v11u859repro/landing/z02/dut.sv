module top;
  logic [7:0] v0 = 4'b1010;
  logic [15:0] v1 = 8'hF0;
  bit [7:0] v2 = 3'o5;
  if (1) begin : blk
    logic [7:0] w0 = 4'b1010;
    logic [15:0] w1 = 8'hF0;
    reg [9:0] w2 = 10'd5;
  end
endmodule
