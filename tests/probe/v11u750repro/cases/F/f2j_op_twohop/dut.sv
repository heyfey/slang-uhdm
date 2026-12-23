module top (input logic [7:0] a, output logic [7:0] y);
  if (1) begin : ga
    logic [7:0] u, v;
    assign u = a;
    if (1) begin : ge
      if (1) begin : gd
        assign v = u + 8'd1;
      end
    end
    assign y = v;
  end
endmodule
