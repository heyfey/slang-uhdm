task automatic t(input logic a, input logic b, output logic o);
  o = a;
  if (o) o = b;
endtask
module dut (input logic a, input logic b, output logic o);
  always_comb t(a, b, o);
endmodule
