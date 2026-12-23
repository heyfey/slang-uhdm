interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [link.WIDTH*2-1:0] y);
  localparam int K = link.WIDTH * 4;
  assign y = '0;
endmodule
module rx0 (chan_if lk, output logic [31:0] y);
  localparam int K = lk.WIDTH * 5;
  assign y = K;
endmodule
module top (output logic [31:0] y, y2);
  chan_if u_ch ();
  rx0 u_0 (.lk(u_ch), .y(y2));
  rx u_rx (.link(u_ch), .y(y[11:0]));
endmodule
