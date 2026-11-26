module m #(parameter int W = 2, type T = logic [W-1:0]) (input T a, output T o);
  assign o = ~a;
endmodule
module dut (input logic [7:0] a, output logic [7:0] o, output logic [3:0] q, output logic [1:0] r);
  m #(.W(8)) u1 (.a(a), .o(o));
  m #(.W(4)) u2 (.a(a[3:0]), .o(q));
  m u3 (.a(a[1:0]), .o(r));
endmodule
