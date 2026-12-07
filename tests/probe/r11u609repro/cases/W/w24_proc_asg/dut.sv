module dut(input logic [7:0] a, input logic [3:0] b, output logic o);
  logic [7:0] p;
  always_comb begin
    p = a;
    p[3:0] = b;
    o = p[0];
    o = ^p;
  end
endmodule
