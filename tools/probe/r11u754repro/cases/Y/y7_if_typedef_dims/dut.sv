interface sel #(
  parameter int W = 8,
  parameter int N = 2
);
  typedef logic [W-1:0] w_t;
  function automatic w_t [N-1:0] demux(w_t data);
    w_t [N-1:0] d;
    for (int i = 0; i < N; ++i) begin
      d[i] = data;
    end
    return d;
  endfunction
endinterface
module top;
  sel s();
endmodule
