// grandchild with a gate under a hoisted named (triggering) child
module dut(input logic x, input logic y, output wire a);
  if (1) begin
    if (1) begin : nm
      if (1) begin
        and g1(a, x, y);
      end
    end
  end
endmodule
