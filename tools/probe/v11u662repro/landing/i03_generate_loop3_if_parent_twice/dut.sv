module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module mid(input logic [1:0] a, output logic [1:0] o [4]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c [1:0] (a[1:0], o[i]);
  end
  if (1) begin : g
    ch c [1:0] (a, o[3]);
  end
endmodule
module top(input logic [1:0] a, output logic [1:0] o [4], output logic [1:0] p [4]);
  mid m0 (.a(a), .o(o));
  mid m1 (.a(~a), .o(p));
endmodule
