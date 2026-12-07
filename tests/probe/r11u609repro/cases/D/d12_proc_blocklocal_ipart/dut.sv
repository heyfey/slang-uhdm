module dut(input logic [7:0] a, input logic [3:0] b, input logic [1:0] k, output logic [7:0] o);
  always_comb begin
    logic [7:0] p;
    p = a;
    p[k*4 +: 4] = b;
    o = p;
  end
endmodule
