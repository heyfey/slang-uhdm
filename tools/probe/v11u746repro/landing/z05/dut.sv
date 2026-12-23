module red #(
  parameter int N = 5
)(
  input  logic [N-1:0] i_data,
  output logic         o_result
);
  function automatic bit [N-1:0][15:0] widths(int n);
    bit [N-1:0][15:0] list;
    int               idx;
    list = '0;
    idx  = 0;
    for (int k = n; k > 0; k -= 2) begin
      list[idx] = (k >= 2) ? 16'd2 : 16'd1;
      idx += 1;
    end
    return list;
  endfunction
  function automatic int total(bit [N-1:0][15:0] l);
    int r;
    r = 0;
    for (int i = 0; i < N; ++i) begin
      r += l[i];
    end
    return r;
  endfunction
  localparam bit [N-1:0][15:0] W_LIST = widths(N);
  localparam int               TOTAL  = total(W_LIST);
  generate
    if (TOTAL == N) begin : g_ok
      assign o_result = |i_data;
    end
    else begin : g_ok
      assign o_result = 1'b0;
    end
  endgenerate
endmodule

module top (input logic [6:0] d, output logic o0, output logic o1);
  red #(.N(5)) u0 (.i_data(d[4:0]), .o_result(o0));
  red #(.N(7)) u1 (.i_data(d), .o_result(o1));
endmodule
