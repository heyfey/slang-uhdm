package hp;
  typedef struct packed { logic [7:0] wid; logic [3:0] dep; logic en; } h_t;
endpackage
module kid #(parameter hp::h_t HCF = '{wid: 8'd12, dep: 4'd5, en: 1'b0}, parameter int K = 2) (output int o);
  if (K > 1) begin : g
    localparam int W = HCF.dep + K;
    assign o = W;
  end
endmodule
module top(output int o); kid u(.o(o)); endmodule
