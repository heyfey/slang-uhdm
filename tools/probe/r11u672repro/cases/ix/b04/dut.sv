module dut(input logic [3:0] arr [4], output logic x);
  int q[$];
  always_comb begin
    x = q.size()[0];
  end
endmodule
