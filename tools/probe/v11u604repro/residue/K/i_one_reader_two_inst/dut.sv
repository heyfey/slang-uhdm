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
module top (output logic [31:0] y, y2);
  chan_if u_c1 ();
  chan_if #(.WIDTH(5)) u_c2 ();
  rx u_r1 (.link(u_c1), .y(y));
  rx u_r2 (.link(u_c2), .y(y2));
endmodule
