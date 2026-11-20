package a30_pkg;
  parameter int PN = 3;
  function automatic int pf(input int x);
    int t [PN];
    t[0] = x;
    return t[0];
  endfunction
endpackage
module a30_local_scopes #(parameter int P = 2) (input logic clk, output int o);
  import a30_pkg::*;
  function automatic int mf(input int x);
    int t [P];
    int u [P+2];
    t[0] = x; u[0] = x;
    return t[0] + u[0];
  endfunction
  task automatic mt(output int y);
    int w [P*3];
    w[0] = 1; y = w[0];
  endtask
  always_ff @(posedge clk) begin : blk
    int b [P];
    b[0] = 1;
    o <= b[0] + mf(1) + pf(2);
  end
endmodule
