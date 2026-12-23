module top (input logic [7:0] a, output logic [7:0] y);
  if (1) begin : g
    logic [7:0] s, f;
    assign s = a;
    assign f = s;
    assign y = f;
  end
endmodule
