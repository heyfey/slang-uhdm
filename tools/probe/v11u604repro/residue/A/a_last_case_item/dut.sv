interface chan_if #(parameter int WIDTH = 6, parameter int DEPTH = 3);
  logic [31:0] data;
endinterface
module sub #(parameter int Q = 1) (output logic o);
  assign o = Q[0];
endmodule
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
  case (3)
    link.WIDTH - 3: begin : g3 assign y[30] = 1; end
    default: begin : gd assign y[30] = 0; end
  endcase
endmodule
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
endmodule
