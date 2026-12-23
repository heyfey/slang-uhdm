module top (input logic [7:0] a, output logic [7:0] y [3]);
  for (genvar r = 0; r < 3; r++) begin : g
    logic [7:0] s, f, h;
    assign s = a;
    assign f = s;
    assign h = f;
    assign y[r] = h;
  end
endmodule
