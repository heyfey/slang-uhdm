interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
program rxp (chan_if lk);
  logic [lk.WIDTH*3-1:0] v;
endprogram
module top ();
  chan_if u_ch ();
  rxp u_rp (.lk(u_ch));
endmodule
