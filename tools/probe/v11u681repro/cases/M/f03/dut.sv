module top(input logic [15:0] i, output logic [15:0] o, output logic q);
  typedef logic [3:0] n_t;
  localparam int W [2] = '{4, 8};
  localparam n_t N [2] = '{4'd3, 4'd9};
  localparam int M [2][2] = '{'{1, 2}, '{3, 4}};
  function automatic int PK(input int a [2]);
    PK = a[0];
    if (a[1] > a[0]) PK = a[1];
  endfunction
  function automatic int NN(input n_t a [2]);
    NN = 1;
    if (a[1] > 4'd8) NN = 2;
  endfunction
  function automatic int MM(input int a [2][2]);
    MM = 0;
    if (a[1][0] == 3) MM = a[1][1];
  endfunction
  function automatic int NC(input int a [2]);
    NC = a[0] + a[1];
  endfunction
  logic [PK(W)-1:0] x;
  logic [NN(N):0] y;
  localparam int L = MM(M);
  assign x = i[PK(W)-1:0];
  assign y = i[NN(N):0];
  if (PK(W) == 8) begin : g8
    assign q = i[L];
  end else begin : gn
    assign q = 1'b0;
  end
  assign o = {x, 5'b0, y} ^ 16'(NC(W));
endmodule
