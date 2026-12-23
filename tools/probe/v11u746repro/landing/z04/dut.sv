module sub #(
  parameter int N = 6
)(
  output logic [7:0] o
);
  function automatic int down(int n);
    int r;
    int k;
    r = 100;
    k = n;
    while (k > 0) begin
      r -= 3;
      k -= 1;
    end
    return r;
  endfunction
  function automatic int pow2(int n);
    int r;
    r = 1;
    for (int i = 0; i < n; ++i) begin
      r *= 2;
    end
    return r;
  endfunction
  localparam int A = down(N);
  localparam int B = pow2(N);
  generate
    if (A > 50) begin : g_a
      assign o = 8'(B);
    end
    else begin : g_a
      assign o = 8'd0;
    end
  endgenerate
endmodule

module top (output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] o2);
  sub #(.N(6)) u0 (.o(o0));
  sub #(.N(20)) u1 (.o(o1));
  if (1) begin : g
    sub #(.N(3)) u2 (.o(o2));
  end
endmodule
