// pass 564 grid A a35_paramwidth: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module sub #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] y);
  var type(a) t;
  assign t = a;
  assign y = t;
endmodule
module dut(input logic [7:0] a, output logic [3:0] y1, output logic [7:0] y2);
  sub u1(.a(a[3:0]), .y(y1));
  sub #(.W(8)) u2(.a(a), .y(y2));
endmodule
