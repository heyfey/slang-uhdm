package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef struct packed { logic [1:0][4:0] lane; logic ok; } ln_t;
endpackage
module sink #(parameter int WID = 1) (input logic [WID-1:0] d_i, output logic [31:0] q_o);
  assign q_o = 32'(d_i);
endmodule
module top (input pk::pkt_t [2:0] pv, output logic [7:0][31:0] o);
  if (1) begin : gb
    pk::ln_t [1:0] pv;
    assign pv = '0;
    sink #(.WID($bits(pv[1].lane))) u0 (.d_i('0), .q_o(o[0]));
  end
endmodule
