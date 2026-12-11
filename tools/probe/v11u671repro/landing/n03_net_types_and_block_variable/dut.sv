module top(input logic [7:0] a, output logic [7:0] o);
  logic [7:0] m;
  assign m = ~a;
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    tri [7:0] t = gl;
    wand [7:0] wa = gl & m;
    wire signed [7:0] ws = gl;
    logic [7:0] lv = 8'h1;
    wire [7:0] w = lv ^ gl;
    assign o = t ^ wa ^ ws ^ w;
  end
endmodule
