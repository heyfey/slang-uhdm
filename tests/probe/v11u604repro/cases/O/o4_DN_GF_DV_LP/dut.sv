interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  wire [link.WIDTH*2-1:0] n_0;
  for (genvar i_1 = 0; i_1 < link.WIDTH * 2; i_1++) begin : gf_1
    assign y[i_1] = link.data[i_1];
  end
  logic [link.WIDTH*2-1:0] v_2;
  localparam int K_3 = link.WIDTH * 2;
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
