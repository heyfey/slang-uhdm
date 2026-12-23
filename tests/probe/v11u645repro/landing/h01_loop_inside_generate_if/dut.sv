module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  if (E > W) begin : c
    for (genvar i = 0; i < 2; i++) begin : g
      assign o[i][E:W] = m[i][2:1];
    end
  end
endmodule
