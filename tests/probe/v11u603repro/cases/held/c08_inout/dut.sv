module sb(inout wire a, input logic e);
  assign a = e ? 1'b1 : 1'bz;
endmodule
module dut(inout wire [1:0] b, input logic e);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      sb u(.a(b[i]), .e(e));
    end
  end
endmodule
