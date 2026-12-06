interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
endinterface
module rx #(parameter int N = 1) (chan_if link, output logic [31:0] y);
  if (N == 1) begin : ga
    logic [link.WIDTH*2-1:0] v;
  end else begin : gb
    logic [link.WIDTH*3-1:0] w;
  end
  assign y = '0;
endmodule
module top (output logic [31:0] y, y2);
  chan_if u_ch ();
  rx #(.N(2)) u_b (.link(u_ch), .y(y2));
  rx #(.N(1)) u_a (.link(u_ch), .y(y));
endmodule
