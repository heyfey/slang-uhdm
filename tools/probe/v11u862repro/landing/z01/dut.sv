module leaf #(parameter W = 4) (input [W-1:0] a, input en, output [W-1:0] q, output [W-1:0] w);
  wire [W-1:0] a;
  wire en;
  reg [W-1:0] q;
  wire [W-1:0] w;
  assign w = en ? ~a : a;
  always @* q = a + {{(W-1){1'b0}}, en};
endmodule
module top(input [7:0] d, input e, output [7:0] o1, output [3:0] o2, output [7:0] o3, output [3:0] o4);
  leaf #(.W(8)) u1(.a(d), .en(e), .q(o1), .w(o3));
  leaf u2(.a(d[3:0]), .en(e), .q(o2), .w(o4));
endmodule
