module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  function automatic int cnt(bit [7:0][15:0] l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += (l[i] | 4);
    end
    return r;
  endfunction
  localparam bit [7:0][15:0] LIST = {8{16'd3}};
  localparam int NEXT = cnt(LIST);

  generate
    if (NEXT < 3) begin : g_lt
      logic a_mark;
      always_comb begin
        a_mark = 1'b1;
      end
    end
    else begin : g_lt
      logic b_mark;
      always_comb begin
        b_mark = 1'b0;
      end
    end
    if (NEXT > 50) begin : g_big
      logic c_mark;
      always_comb begin
        c_mark = 1'b1;
      end
    end
    else begin : g_big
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
