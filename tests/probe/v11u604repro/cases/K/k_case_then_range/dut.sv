interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  case (link.WIDTH * 1)
    6: begin : g6 assign y = '1; end
    default: begin : gd assign y = '0; end
  endcase
  logic [link.WIDTH*2-1:0] v;
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
