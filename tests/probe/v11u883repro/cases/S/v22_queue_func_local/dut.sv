module t(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic signed [7:0] q [$];
    q.push_back(x);
    return q[0];
  endfunction
  assign y = f(a);
endmodule
