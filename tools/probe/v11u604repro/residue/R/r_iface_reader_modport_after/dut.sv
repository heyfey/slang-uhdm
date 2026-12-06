interface chan_if #(parameter int WIDTH = 6);
  logic [31:0] data;
  modport tx (input data);
endinterface
module rx (chan_if link, output logic [31:0] y);
  for (genvar i = 0; i < link.WIDTH * 2; i++) begin : gf
    assign y[i] = link.data[i];
  end
endmodule
interface rxi (chan_if.tx lk);
  if (lk.WIDTH > 2) begin : gi
    logic q;
  end
endinterface
module top (output logic [31:0] y);
  chan_if u_ch ();
  rx u_rx (.link(u_ch), .y(y));
  rxi u_ri (.lk(u_ch.tx));
endmodule
