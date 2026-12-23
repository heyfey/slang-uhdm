interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  localparam int AW = WIDTH + 1;
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  if (link.WIDTH > 9) begin : ga
    assign y = '0;
  end else if (link.WIDTH > 7) begin : gb
    assign y = '1;
  end else if (link.WIDTH > 5) begin : gc
    assign y = 32'd5;
  end else begin : gd
    assign y = 32'd7;
  end
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
