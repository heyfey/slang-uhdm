primitive myand(output o, input a, input b);
  table
    1 1 : 1;
    0 ? : 0;
    ? 0 : 0;
  endtable
endprimitive
module dut(input logic a, input logic b, output wire [1:0] y);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      myand u(y[i], a, b);
    end
  end
endmodule
