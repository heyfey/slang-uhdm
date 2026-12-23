module top (input logic [7:0] a, output logic [7:0] y);
  logic [2:0][7:0] d;
  assign d[0] = a;
  for (genvar k = 0; k < 2; k++) begin : gr
    logic [7:0] u, v;
    assign u = d[k];
    if (1) begin : ge
      if (1) begin : gd
        assign v = u;
      end
    end
    assign d[k+1] = v;
  end
  assign y = d[2];
endmodule
