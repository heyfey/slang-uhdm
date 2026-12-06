interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
endmodule
module top #(parameter int N = 5) (output logic [31:0] y);
  chan_if #(.WIDTH(N)) u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
