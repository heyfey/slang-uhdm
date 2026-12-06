interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  if (link.WIDTH * 2 > 3) begin : gi_0
    assign y[20] = 1'b1;
  end
  wire [link.WIDTH*2-1:0] n_1;
  localparam int K_2 = link.WIDTH * 2;
  for (genvar i_3 = 0; i_3 < link.WIDTH * 2; i_3++) begin : gf_3
    assign y[i_3] = link.data[i_3];
  end
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
