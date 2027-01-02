module top();
  typedef logic [11:0] w_t;
  function automatic int f(int a); return a + 1; endfunction
  function automatic byte fb(int a); return a + 1; endfunction
  function automatic logic [15:0] fv(int a); return a + 1; endfunction
  function automatic longint fl(int a); return a + 1; endfunction
  localparam T = 0;
  localparam Y = 10;
  localparam byte Yb = 10;
  localparam shortint Ys = 10;
  localparam longint Yl = 10;
  localparam integer Yg = 10;
  localparam int unsigned Yu = 10;
  localparam int Yi = 10;
  localparam logic [7:0] Y8 = 10;
  localparam w_t Yt = 10;
  localparam logic [7:0] A [2:0] = T ? '{1, 2, 0} : '{fb(Y), 10, 0};
  localparam X = A[2];
endmodule
