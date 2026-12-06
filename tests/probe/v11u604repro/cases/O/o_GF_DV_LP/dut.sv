interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i_0 = 0; i_0 < link.WIDTH * 2; i_0++) begin : gf_0
    assign y[i_0] = link.data[i_0];
  end
  logic [link.WIDTH*2-1:0] v_1;
  localparam int K_2 = link.WIDTH * 2;
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
