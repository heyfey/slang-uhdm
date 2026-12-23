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
module top (output logic [31:0] y, y2);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
  if (1) begin : gb
    rx2 u_rx2 (.lk(u_ch), .y(y2));
  end
endmodule
