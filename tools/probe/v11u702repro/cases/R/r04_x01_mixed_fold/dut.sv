module dut (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y [8]);
  function automatic logic [3:0] f_or(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] acc = x | z;
    logic [3:0] m = 4'b0;
    int r = 0;
    m = m | acc;
    r = r + 1;
    return m + 4'(r);
  endfunction
  function automatic logic [3:0] f_add(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] acc = x + z;
    logic [3:0] m = 4'b0;
    m = m | acc;
    return m;
  endfunction
  function automatic logic [3:0] f_cat(input logic [3:0] x, input logic [3:0] z);
    logic [7:0] acc = {x, z};
    logic [3:0] m = 4'b0;
    logic [3:0] k = 4'd3;
    m = acc[3:0] ^ k;
    return m;
  endfunction
  function automatic logic [3:0] f_late(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] k = 4'd2;
    int cnt = 1;
    m = k + 4'd1;
    cnt = cnt * 2;
    m = m & x;
    k = 4'd7;
    cnt = 5;
    return m ^ k ^ 4'(cnt) ^ z;
  endfunction
  function automatic logic [3:0] f_const(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] lit = 4'd9;
    m = lit | 4'd1;
    lit = m;
    return lit;
  endfunction
  function automatic logic [3:0] f_tern(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] n = 4'd1;
    m = x[0] ? 4'd1 : 4'd2;
    n = 4'd6;
    return m ^ n ^ z;
  endfunction
  function automatic logic [3:0] f_sel(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] n = 4'd1;
    m[1:0] = x[3:2];
    n = 4'd4;
    m[3] = z[0];
    n = n + 4'd1;
    return m ^ n;
  endfunction
  function automatic logic [3:0] f_unused(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] n = 4'd1;
    m = 4'd3;
    n = m << 1;
    return n;
  endfunction
  assign y[0] = f_or(a, b);
  assign y[1] = f_add(a, b);
  assign y[2] = f_cat(a, b);
  assign y[3] = f_late(a, b);
  assign y[4] = f_const(a, b);
  assign y[5] = f_tern(a, b);
  assign y[6] = f_sel(a, b);
  assign y[7] = f_unused(a, b);
endmodule
