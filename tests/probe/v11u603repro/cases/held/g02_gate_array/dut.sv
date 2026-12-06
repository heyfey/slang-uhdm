module dut(input logic [1:0] a, input logic [1:0] b, output wire [1:0] y);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 1; i++) begin : arr
      and ga[1:0] (y, a, b);
    end
  end
endmodule
