package hp;
  typedef struct packed { logic [7:0] wid; logic [3:0] dep; logic en; } h_t;
  typedef struct packed { logic [3:0] x; logic [3:0] z; } i_t;
  typedef struct packed { i_t ii; logic [7:0] q; } o_t;
  localparam h_t HC = '{wid: 8'd16, dep: 4'd3, en: 1'b1};
endpackage
module kid #(parameter hp::h_t HCF = '{wid: 8'd12, dep: 4'd5, en: 1'b0}) (output int o);
  if (1) begin : g
    localparam hp::i_t HCF = '{x: 4'd6, z: 4'd7};
    localparam int W = HCF.x;
    assign o = W;
  end
endmodule
module top(output int o); kid u(.o(o)); endmodule
