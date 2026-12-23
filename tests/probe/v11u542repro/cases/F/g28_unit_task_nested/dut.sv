task automatic t(input logic a, input logic b, output logic o);
  o = 1'b0;
  if (a) begin
    if (b) o = 1'b1;
  end
endtask
module dut (input logic a, input logic b, output logic o);
  always_comb t(a, b, o);
endmodule
