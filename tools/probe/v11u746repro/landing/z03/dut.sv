module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  function automatic int cnt(bit [7:0][15:0] l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += ((l[i] != 0) ? 1 : 0);
    end
    return r;
  endfunction
  localparam bit [7:0][15:0] LIST = '{16'd1,16'd0,16'd3,16'd4,16'd5,16'd6,16'd7,16'd8};
  localparam int NEXT = cnt(LIST);

  generate
    if (NEXT == 7) begin : g_seven
      logic a_mark;
      always_comb begin
        a_mark = 1'b1;
      end
    end
    else begin : g_seven
      logic b_mark;
      always_comb begin
        b_mark = 1'b0;
      end
    end
    if (NEXT > 7) begin : g_all
      logic c_mark;
      always_comb begin
        c_mark = 1'b1;
      end
    end
    else begin : g_all
      logic d_mark;
      always_comb begin
        d_mark = 1'b0;
      end
    end
  endgenerate
endmodule

module top;
  logic r0;
  sub #(.N(8)) u0 (.o_result(r0));
endmodule
