package fp;
  function automatic bit pk_eq(int n); return n == 2; endfunction
endpackage
module top #(parameter int K = 2) (output logic [2:0] o [10]);
  function automatic bit f_ret(int n);
    return n == 2;
  endfunction
  function automatic bit f_if(int n);
    if (n == 2) return 1'b1;
    else return 1'b0;
  endfunction
  function automatic bit f_asg(int n);
    f_asg = n != 0;
  endfunction
  function automatic bit f_two(int n);
    if (n > 1) return n == 2;
    return n == 0;
  endfunction
  function automatic bit f_mix(int n);
    if (n > 1) return n == 2;
    return 1'b1;
  endfunction
  function automatic bit f_nest(int n);
    return f_ret(n);
  endfunction
  function automatic logic f_lg(int n);
    return n < 2;
  endfunction
  function bit f_static(int n);
    return n == 1;
  endfunction
  function automatic bit f_two_arg(int n, int m);
    return n == m;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit A0 = f_ret(i);
    localparam bit A1 = f_if(i);
    localparam bit A2 = f_asg(i);
    localparam bit A3 = f_two(i);
    localparam bit A4 = f_mix(i);
    localparam bit A5 = f_nest(i);
    localparam logic A6 = f_lg(i);
    localparam bit A7 = f_static(i);
    localparam bit A8 = f_two_arg(i, K);
    localparam bit A9 = fp::pk_eq(i);
    assign o[0][i] = A0; assign o[1][i] = A1; assign o[2][i] = A2; assign o[3][i] = A3; assign o[4][i] = A4;
    assign o[5][i] = A5; assign o[6][i] = A6; assign o[7][i] = A7; assign o[8][i] = A8; assign o[9][i] = A9;
  end
endmodule
