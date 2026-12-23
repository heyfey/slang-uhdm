interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
endmodule
module rxa (chan_if lk, output logic [31:0] y);
  always_comb y = lk.WIDTH * 3;
endmodule
module top (output logic [31:0] y, y2);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
  rxa u_a (.lk(u_ch), .y(y2));
endmodule
