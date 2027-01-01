module t(input logic [7:0] a, output logic [7:0] y);
  logic [7:0] r;
  initial begin : b
    logic signed [7:0] m [2];
    m[0] = a;
    r = m[0];
  end
  assign y = r;
endmodule
