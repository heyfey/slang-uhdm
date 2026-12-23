interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [31:0] y);
  logic [link.WIDTH*2-1:0] v;
  assign y = v;
endmodule
program rxp (chan_if lk);
  localparam int K = lk.WIDTH * 4;
endprogram
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
  rxp u_rp (.lk(u_ch));
endmodule
