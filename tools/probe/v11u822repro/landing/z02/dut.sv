interface ifc #(parameter int unsigned N = 96) ();
  localparam logic [N-1:0] K = N'(1'b1) << 5;
  logic [N-1:0] s;
endinterface
module top(output logic [99:0] o, output logic [127:0] p);
  localparam logic [99:0] A = 100'h1 << 3;
  localparam logic [63:0] B = 64'h1 << 3;
  localparam logic [64:0] C = 65'h1 << 3;
  localparam logic [127:0] G = 128'h1 + 128'h2;
  localparam logic [127:0] H = 128'd1 << 100;
  localparam int unsigned Z = 72;
  localparam logic [Z-1:0] Q = Z'(2'b11) << 4;
  localparam logic [Z-1:0] R = Z'(1'b1) - Z'(1'b1);
  ifc i0 ();
  ifc #(.N(48)) i1 ();
  if (Z > 64) begin : g
    localparam logic [Z-1:0] GL = Z'(1'b1) << 6;
    logic [Z-1:0] t;
    assign t = GL;
  end
  assign o = A;
  assign p = G | H;
endmodule
