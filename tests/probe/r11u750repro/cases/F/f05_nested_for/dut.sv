module top (input logic [7:0] a, output logic [7:0] y);
  logic [2:0][7:0] d;
  assign d[0] = a;
  for (genvar k = 0; k < 2; k++) begin : gr
    logic [7:0] u, v;
    assign u = d[k];
    for (genvar j = 0; j < 1; j++) begin : gj
      assign v = u;
    end
    assign d[k+1] = v;
  end
  assign y = d[2];
endmodule
