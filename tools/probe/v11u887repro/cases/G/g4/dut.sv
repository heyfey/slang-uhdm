module top();
  function automatic byte fb(int a); return a + 1; endfunction
  localparam int Yi = 10;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam logic [7:0] A [2:0] = '{fb(i), Yi, 0};
    localparam X = A[2];
    localparam Z = A[1];
  end
endmodule
