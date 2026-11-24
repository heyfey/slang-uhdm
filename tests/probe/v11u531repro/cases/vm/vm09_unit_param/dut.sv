parameter int UN = 3;
interface I; logic v; endinterface
module dut (input logic a, output logic y);
  I a1[UN]();
  assign y = a;
endmodule
