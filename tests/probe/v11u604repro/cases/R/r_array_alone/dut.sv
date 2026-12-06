interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx2 (chan_if lk, output logic [31:0] y);
  logic [lk.WIDTH*3-1:0] v;
  assign y = v;
endmodule
module top (output logic [31:0] y2 [2]);
  chan_if u_ch ();
  rx2 u_rx2 [1:0] (.lk(u_ch), .y(y2));
endmodule
