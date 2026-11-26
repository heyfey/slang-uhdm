// non-trigger hoisted child holds a module instance
module leaf(input logic x, output logic y); assign y = x; endmodule
module dut(input logic x, output logic a, output logic b);
  if (1) begin
    if (1) begin
      leaf u1(x, a);
    end
    if (1) begin
      leaf u2(x, b);
    end
  end
endmodule
