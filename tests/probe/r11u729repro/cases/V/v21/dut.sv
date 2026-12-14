module core #(parameter int N = 2, parameter int unsigned P [N-1:0][0:1] = '{default: {32'b0, 32'b0}}) (output logic [31:0] o);
  function automatic int f();
    int r = 0;
    for (int unsigned i = 0; i < N; ++i)
      r = r + P[i][1];
    return r;
  endfunction
  localparam int Q = f();
  assign o = Q;
endmodule
module top(output logic [31:0] o);
  core #(.N(2)) u(.o);
  core #(.N(2), .P('{'{5, 1}, '{9, 2}})) v();
endmodule
