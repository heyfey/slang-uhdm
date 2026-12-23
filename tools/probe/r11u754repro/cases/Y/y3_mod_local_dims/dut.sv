module sel #(
  parameter int W = 8,
  parameter type T = logic [W-1:0],
  parameter int N = 2
)(input T i, output T [N-1:0] o);
  function automatic T [N-1:0] demux(T data);
    T [N-1:0] d;
    for (int i = 0; i < N; ++i) begin
      d[i] = data;
    end
    return d;
  endfunction
  assign o = demux(i);
endmodule
module top(input logic [7:0] i, output logic [1:0][7:0] o);
  sel s(.i(i), .o(o));
endmodule
