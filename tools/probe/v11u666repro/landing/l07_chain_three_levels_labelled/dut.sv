module leaf(input logic a, output logic y);
  always_comb begin
    y = 1'b0;
    lf: if (a) y = 1'b1;
  end
endmodule
module mid(input logic a, output logic y);
  leaf u (.a(a), .y(y));
endmodule
module top(input logic a, output logic o, output logic p);
  mid m0 (.a(a), .y(o));
  mid m1 (.a(~a), .y(p));
endmodule
