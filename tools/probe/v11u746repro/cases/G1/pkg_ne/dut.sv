package pk;
  typedef bit [7:0][15:0] t_l;
  localparam t_l PL = '{16'd3,16'd3,16'd3,16'd3,16'd3,16'd3,16'd3,16'd3};
endpackage

module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  typedef bit [7:0][15:0] t_l;
  function automatic int cnt(t_l l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += ((l[i] != 0) ? 1 : 0);
    end
    return r;
  endfunction
  localparam t_l LIST = '0;
  localparam int NEXT = cnt(pk::PL);

  generate
    if (NEXT > 0) begin : g_pos
      logic a_mark;
      always_comb begin
        a_mark = 1'b1;
      end
    end
    else begin : g_pos
      logic b_mark;
      always_comb begin
        b_mark = 1'b0;
      end
    end
    if (NEXT == 8) begin : g_eqt
      logic c_mark;
      always_comb begin
        c_mark = 1'b1;
      end
    end
    else begin : g_eqt
      logic d_mark;
      always_comb begin
        d_mark = 1'b0;
      end
    end
    if (NEXT == 1) begin : g_eq1
      logic e_mark;
      always_comb begin
        e_mark = 1'b1;
      end
    end
    else begin : g_eq1
      logic f_mark;
      always_comb begin
        f_mark = 1'b0;
      end
    end
    if (NEXT < 3) begin : g_lt3
      logic g_mark;
      always_comb begin
        g_mark = 1'b1;
      end
    end
    else begin : g_lt3
      logic h_mark;
      always_comb begin
        h_mark = 1'b0;
      end
    end
  endgenerate
endmodule

module top;
  logic r0;
  sub #(.N(8)) u0 (.o_result(r0));
endmodule
