module top #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] o, output logic [7:0] o3 [3]);
  logic [7:0] m;
  assign m = ~a;
  wire [7:0] mn = a;
  if (P == 0) begin : g0
    assign o = 8'h0;
  end else begin : g
    wire [7:0] gl;
    assign gl = a;
    logic [7:0] gv;
    assign gv = a;
    wire [7:0] w = gl ^ 8'h1;
    assign o = w;
  end
endmodule
