interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [31:0] y);
  parameter int K = link.WIDTH * 2;
  assign y = K;
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
