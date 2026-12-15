module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  function automatic int cnt(bit [7:0][15:0] l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += (l[i] & 1);
    end
    return r;
  endfunction
  function automatic bit [7:0][15:0] mk(int n);
    bit [7:0][15:0] t;
    t = '0;
    for (int j = 0;j < 8;++j) t[j] = 16'(n+j);
    return t;
  endfunction
  localparam bit [7:0][15:0] LIST = mk(N);
  localparam int NEXT = cnt(LIST);

  generate
    if (NEXT > 1) begin : g_reduce
      logic a_mark;
      always_comb begin
        a_mark = 1'b1;
      end
    end
    else begin : g_reduce
      logic b_mark;
      always_comb begin
        b_mark = 1'b0;
      end
    end
  endgenerate
endmodule

module top;
  logic r0;
  sub #(.N(8)) u0 (.o_result(r0));
endmodule
