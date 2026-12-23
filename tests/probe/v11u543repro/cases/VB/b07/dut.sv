// a named child named xgenblk1 in an unnamed block, alone
module dut(input logic x, input logic y, output wire a);
  if (1) begin
    if (1) begin : xgenblk1
      and g1(a, x, y);
    end
  end
endmodule
