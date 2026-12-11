module ch #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] o, output logic [7:0] o3 [3]);
  logic [7:0] m;
  assign m = ~a;
  wire [7:0] mn = a;
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    logic [7:0] gv;
    assign gv = a;
    wire [7:0] w = 8'h1 ^ gl;
    assign o = w;
  end
endmodule
module top(input logic [7:0] a, output logic [7:0] o0, output logic [7:0] o1);
  logic [7:0] u0, u1 [3], v1 [3];
  ch c0(.a(a), .o(o0), .o3(u1));
  ch c1(.a(a), .o(o1), .o3(v1));
endmodule
