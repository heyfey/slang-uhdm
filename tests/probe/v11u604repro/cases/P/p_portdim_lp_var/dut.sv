interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [link.WIDTH*2-1:0] y);
  logic [link.WIDTH*3-1:0] v;
  localparam int K = link.WIDTH * 4;
  assign y = '0;
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y[11:0]));
endmodule
