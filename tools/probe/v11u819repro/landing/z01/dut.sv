package pk;
  localparam int unsigned SH = 3;
  typedef logic [(4'd1 << 2):0] vec_t;
  typedef enum logic [10:0] { E0 = 8'h2 << 3, E1 = 9'd3 << 2, E2 = 11'd1 << 0 } e_t;
  typedef e_t earr_t [(2'd1 << 1)];
endpackage
module leaf #(parameter int W = 4) (input logic [(6'd1 << 3)-1:0] a, output logic [(5'd3 << 1):0] y);
  import pk::*;
  logic [(8'h1 << SH):0] t;
  vec_t v;
  earr_t ea;
  if (W > 2) begin : g
    logic [63:0] q;
    assign q[15:0] = 12'd5 << 4;
    assign t = (W == 4) ? 7'd9 << 2 : 7'd1 <<< 1;
  end
  for (genvar i = 0; i < 2; i++) begin : f
    logic [39:0] r;
    assign r = 32'd2 << 6'd7;
  end
  assign y = a[6:0];
  assign v = '0;
endmodule
module y01 (input logic [7:0] a, output logic [6:0] y0, y1);
  leaf u0 (a, y0);
  if (1) begin : h
    leaf #(8) u1 (a, y1);
  end
endmodule
