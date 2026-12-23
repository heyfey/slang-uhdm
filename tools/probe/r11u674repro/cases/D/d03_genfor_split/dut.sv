module top (input logic [7:0] a, output logic [7:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [7:0] s;
    logic [7:0] f;
    assign s = a;
    assign f = s;
    assign y[r] = f;
  end
endmodule
