interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, chan_if lk2, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
  logic [lk2.WIDTH*3-1:0] v;
endmodule
module top (output logic [31:0] y);
  chan_if u_c1 ();
  chan_if u_c2 ();
  rx u_rx (.link(u_c1), .lk2(u_c2), .y(y));
endmodule
