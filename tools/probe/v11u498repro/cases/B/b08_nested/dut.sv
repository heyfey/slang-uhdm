package hp;
  typedef struct packed { logic [7:0] wid; logic [3:0] dep; logic en; } h_t;
  typedef struct packed { logic [3:0] x; logic [3:0] z; } i_t;
  typedef struct packed { i_t ii; logic [7:0] q; } o_t;
  localparam h_t HC = '{wid: 8'd16, dep: 4'd3, en: 1'b1};
endpackage
module kid #(parameter hp::o_t OC = '{ii: '{x: 4'd1, z: 4'd2}, q: 8'd3}) (output int o);
  localparam int W = OC.ii.z + OC.q;
  assign o = W;
endmodule
module top(output int o); kid u(.o(o)); endmodule
