package p;
  typedef struct packed {
    logic [7:0] x;
    logic [3:0] y;
    logic z;
  } s_t;
  localparam s_t PK = '{x: 8'd3, y: 4'hA, z: 1'b1};
endpackage
module leaf #(
    parameter p::s_t C = '{x: 8'd1, y: 4'h2, z: 1'b0},
    parameter int SEL = 0
) (
    input logic [7:0] a,
    output logic [7:0] o
);
  localparam p::s_t PS = '{x: 8'd9, y: 4'd5, z: 1'b1};
  if (SEL == 0) begin : g0
    localparam logic [7:0] K = PS.z ? PS.x : 8'd0;
    localparam logic [3:0] N = ~C.y;
    assign o = a + K + {4'b0, N};
  end else begin : g1
    localparam logic [7:0] K = C.x + 8'd1;
    localparam p::s_t W = PS;
    assign o = a ^ K ^ W.x;
  end
  for (genvar i = 0; i < 2; i++) begin : gl
    localparam logic [7:0] T = (i == 0) ? p::PK.x : C.x;
    wire [7:0] t = T;
  end
endmodule
module top;
  logic [7:0] a, o0, o1;
  leaf u0 (
      .a(a),
      .o(o0)
  );
  leaf #(
      .C('{x: 8'd7, y: 4'h1, z: 1'b1}),
      .SEL(1)
  ) u1 (
      .a(a),
      .o(o1)
  );
endmodule
