package hp;
  typedef struct packed { logic [7:0] wid; logic [3:0] dep; logic en; } h_t;
  typedef struct packed { logic [3:0] x; logic [3:0] z; } i_t;
  typedef struct packed { i_t ii; logic [7:0] q; } o_t;
  localparam h_t HC = '{wid: 8'd16, dep: 4'd3, en: 1'b1};
endpackage
module kid #(parameter hp::h_t HCF = '{wid: 8'd12, dep: 4'd5, en: 1'b0}) (output int o);
  if (HCF.en) begin : g1
    localparam int W = HCF.dep;
    assign o = W;
  end else begin : g0
    localparam int W = HCF.wid;
    assign o = W;
  end
endmodule
module top(output int o); kid u(.o(o)); endmodule
