interface lnk; logic [1:0] v; modport m (output v); endinterface
module drvm (lnk.m l, input logic [1:0] a); assign l.v = a; endmodule
module dut (input logic [1:0] a, output logic [5:0] y);
  lnk ls [3] ();
  for (genvar g = 0; g < 3; g++) begin : gd
    drvm d (.l(ls[g]), .a(a + 2'(g)));
    assign y[2*g +: 2] = ls[g].v;
  end
endmodule
