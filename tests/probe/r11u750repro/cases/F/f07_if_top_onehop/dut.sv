module top (input logic [7:0] a, output logic [7:0] y);
  if (1) begin : ga
    logic [7:0] u, v;
    assign u = a;
    if (1) begin : ge
      assign v = u;
    end
    assign y = v;
  end
endmodule
