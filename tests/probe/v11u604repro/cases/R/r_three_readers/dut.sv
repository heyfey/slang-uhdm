interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
endmodule
module rx2 (chan_if lk, output logic [31:0] y);
  logic [lk.WIDTH*3-1:0] v;
  assign y = v;
endmodule
module rx3 (chan_if q, output logic [31:0] y);
  if (q.WIDTH > 2) begin : gi
    assign y = '1;
  end
endmodule
module top (output logic [31:0] y, y2, y3);
  chan_if u_ch ();
  rx2 u_a (.lk(u_ch), .y(y2));
  rx3 u_c (.q(u_ch), .y(y3));
  rx u_b (.link(u_ch), .y(y));
endmodule
