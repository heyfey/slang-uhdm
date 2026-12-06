interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  logic [link.WIDTH*2-1:0] v_0;
  if (link.WIDTH * 2 > 3) begin : gi_1
    assign y[20] = 1'b1;
  end
  for (genvar i_2 = 0; i_2 < link.WIDTH * 2; i_2++) begin : gf_2
    assign y[i_2] = link.data[i_2];
  end
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
