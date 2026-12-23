interface sel #(
  parameter int W = 8,
  parameter type T = logic [W-1:0],
  parameter int N = 2
);
  function automatic T [N-1:0] demux(T data);
    T [N-1:0] d;
    for (int i = 0; i < N; ++i) begin
      d[i] = data;
    end
    return d;
  endfunction
endinterface
module top;
  sel s();
endmodule
