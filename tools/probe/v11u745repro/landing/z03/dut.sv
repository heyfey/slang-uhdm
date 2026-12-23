package p;
  typedef logic [4:0] v5_t;
endpackage
module leaf import p::*; #(parameter int M = 2) (output logic [7:0] q, output logic [4:0] r);
  if (M > 1) begin : g
    localparam v5_t        A = 5'd3;
    localparam v5_t        B = 5'h1F;
    localparam v5_t        C = '0;
    localparam logic [7:0] D = 8'd200;
    localparam int         E = 7;
    localparam             F = 3'd5;
    localparam bit [2:0]   G = 3'b101;
    localparam v5_t        H = 5'd3 + 5'd1;
    localparam int unsigned I = 4'd9;
    assign q = D + 8'(E) + 8'(F) + 8'(G) + 8'(I);
    assign r = A ^ B ^ C ^ H;
  end else begin : n
    assign q = '0;
    assign r = '0;
  end
endmodule
module top (output logic [7:0] q0, q1, output logic [4:0] r0, r1);
  leaf u0 (.q(q0), .r(r0));
  leaf #(.M(3)) u1 (.q(q1), .r(r1));
endmodule
