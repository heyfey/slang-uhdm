module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] q [$];
    q.push_back(8'd0);
    q[off] = 8'd1;
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
