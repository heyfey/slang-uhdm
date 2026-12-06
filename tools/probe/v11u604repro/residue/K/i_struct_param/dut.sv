typedef struct packed { logic [3:0] w; logic [3:0] d; } cfg_t;
interface chan_if #(parameter cfg_t CFG = '{w: 4'd6, d: 4'd3}, parameter int WIDTH = 6);
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.CFG.w; i++) begin : gf
    assign y[i] = link.data[i];
  end
  if (link.WIDTH > 2) begin : gi
    assign y[31] = 1'b1;
  end
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
