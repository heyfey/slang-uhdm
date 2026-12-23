module dut(input logic [7:0] a, input logic [3:0] b, output logic o);
  logic [7:0] p;
  always_comb begin
    p = a;
    p[3:0] = b;
    o = 1'b0;
    if (p != 8'b0) o = 1'b1;
  end
endmodule
