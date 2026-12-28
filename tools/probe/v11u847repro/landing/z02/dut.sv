`define CAT(a,b) a``b
`define MK(n, v) parameter `CAT(P_,n) = v
`define ASG(l, r) assign l = r
module y02 #(`MK(A, 3), `MK(B, 8'h1F)) (input [7:0] i, output [7:0] o, o2);
  localparam `CAT(L,0) = `CAT(P_,A) + 1;
  `ASG(o, i + `CAT(P_,B));
  `ASG(`CAT(o,2), `CAT(8'd,7));
endmodule
