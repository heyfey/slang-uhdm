module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module mid(input logic [5:0] a, output logic [5:0] o);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c [1:0] (.a(a[2*i +: 2]), .y(o[2*i +: 2]));
  end
endmodule
module top(input logic [5:0] a, output logic [5:0] o, output logic [5:0] p);
  mid m0 (.a(a), .o(o));
  mid m1 (.a(~a), .o(p));
endmodule
