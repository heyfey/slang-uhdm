package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef struct packed { logic [1:0][4:0] lane; logic ok; } ln_t;
endpackage
module sink #(parameter int WID = 1) (input logic [31:0] d_i, output logic [31:0] q_o);
  if (WID > 4) begin : big
    logic [WID-1:0] t;
    assign t = d_i[WID-1:0];
    assign q_o = 32'(t);
  end else begin : sm
    assign q_o = 0;
  end
endmodule
module top (input pk::pkt_t [2:0] pv, input pk::pkt_t ps, input pk::ln_t [1:0] lq, output logic [7:0][31:0] o);
  sink #(.WID($bits(pv[0].hdr))) u0 (.d_i('0), .q_o(o[0]));
endmodule
