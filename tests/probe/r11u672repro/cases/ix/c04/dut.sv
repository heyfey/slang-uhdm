module dut(output logic x);
  int q[$];
  always_comb begin
    if (q.size[0]) x = 1'b1;
    else x = 1'b0;
  end
endmodule
