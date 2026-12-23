module dut (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y [5]);
  function automatic logic [3:0] f_if(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] n = 4'd1;
    if (x[0]) m = 4'd2;
    else m = 4'd3;
    n = 4'd5;
    return m | n | z;
  endfunction
  function automatic logic [3:0] f_loop(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    int cnt = 0;
    for (int i = 0; i < 4; i++) begin
      logic t = x[i] & z[i];
      m[i] = t;
      cnt = cnt + 1;
    end
    cnt = 7;
    return m ^ 4'(cnt);
  endfunction
  function automatic logic [3:0] f_case(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'b0;
    logic [3:0] n = 4'd1;
    case (x[1:0])
      2'd0: m = 4'd1;
      2'd1: m = ~z;
      default: m = 4'd9;
    endcase
    n = 4'd3;
    return m ^ n;
  endfunction
  function automatic logic [3:0] f_out(input logic [3:0] x, output logic [3:0] w);
    logic [3:0] m = 4'd4;
    w = x & 4'd3;
    m = 4'd6;
    return m;
  endfunction
  function automatic logic [3:0] f_ret(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] m = 4'd4;
    if (x == z) return 4'd0;
    m = 4'd8;
    return m;
  endfunction
  logic [3:0] w;
  assign y[0] = f_if(a, b);
  assign y[1] = f_loop(a, b);
  assign y[2] = f_case(a, b);
  always_comb y[3] = f_out(a, w);
  assign y[4] = f_ret(a, b) ^ w;
endmodule
