interface ifc(input logic [3:0] d);
  if (1) begin : g
    enum logic [1:0] {A, B} st;
    assign st = d[0] ? B : A;
  end
  logic q;
  assign q = (g.st == g.B);
endinterface
module top(input logic [3:0] d, output logic o);
  ifc i (.d(d));
  assign o = i.q;
endmodule
