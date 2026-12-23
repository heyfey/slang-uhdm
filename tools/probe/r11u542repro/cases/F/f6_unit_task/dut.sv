task automatic t(output logic o, input logic a, input logic b);
  if (a) o = b;
  else o = 1'b0;
endtask
module dut (input logic a, input logic b, output logic o);
  always_comb t(o, a, b);
endmodule
